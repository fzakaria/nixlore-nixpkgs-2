From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: add `developDerivation`
Date: Mon, 19 Dec 2022 20:48:13 +0000
Message-ID: <206915.patch.55124707d7f3@nixpkgs.nixlore.dev>
In-Reply-To: <206915@nixpkgs.nixlore.dev>
References: <206915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206915/commits/55124707d7f354bd0e6c37aa99f1eb71799671bb
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once NixOS/nix#7480 is merged, this will be an exact hash equivalent
of the derivation which `nix develop` creates directly in C++ code.

Being able to reference this in Nix expressions is essentially to
properly capturing it as a dependency for scripts, and for simply
building the shell as a separate stage before executing it.
---
 pkgs/stdenv/generic/get-env.sh.nix      | 136 ++++++++++++++++++++++++
 pkgs/stdenv/generic/make-derivation.nix |  13 +++
 2 files changed, 149 insertions(+)
 create mode 100644 pkgs/stdenv/generic/get-env.sh.nix

diff --git a/pkgs/stdenv/generic/get-env.sh.nix b/pkgs/stdenv/generic/get-env.sh.nix
new file mode 100644
index 000000000000..b018c2c3fdc0
--- /dev/null
+++ b/pkgs/stdenv/generic/get-env.sh.nix
@@ -0,0 +1,136 @@
+builtins.toFile "get-env.sh" ''
+
+  set -e
+  if [ -e .attrs.sh ]; then source .attrs.sh; fi
+
+  export IN_NIX_SHELL=impure
+  export dontAddDisableDepTrack=1
+
+  if [[ -n $stdenv ]]; then
+      source $stdenv/setup
+  fi
+
+  # Better to use compgen, but stdenv bash doesn't have it.
+  __vars="$(declare -p)"
+  __functions="$(declare -F)"
+
+  __dumpEnv() {
+      printf '{\n'
+
+      printf '  "bashFunctions": {\n'
+      local __first=1
+      while read __line; do
+          if ! [[ $__line =~ ^declare\ -f\ (.*) ]]; then continue; fi
+          __fun_name="''${BASH_REMATCH[1]}"
+          __fun_body="$(type $__fun_name)"
+          if [[ $__fun_body =~ \{(.*)\} ]]; then
+              if [[ -z $__first ]]; then printf ',\n'; else __first=; fi
+              __fun_body="''${BASH_REMATCH[1]}"
+              printf "    "
+              __escapeString "$__fun_name"
+              printf ':'
+              __escapeString "$__fun_body"
+          else
+              printf "Cannot parse definition of function '%s'.\n" "$__fun_name" >&2
+              return 1
+          fi
+      done < <(printf "%s\n" "$__functions")
+      printf '\n  },\n'
+
+      printf '  "variables": {\n'
+      local __first=1
+      while read __line; do
+          if ! [[ $__line =~ ^declare\ (-[^ ])\ ([^=]*) ]]; then continue; fi
+          local type="''${BASH_REMATCH[1]}"
+          local __var_name="''${BASH_REMATCH[2]}"
+
+          if [[ $__var_name =~ ^BASH_ || \
+                $__var_name =~ ^COMP_ || \
+                $__var_name = _ || \
+                $__var_name = DIRSTACK || \
+                $__var_name = EUID || \
+                $__var_name = FUNCNAME || \
+                $__var_name = HISTCMD || \
+                $__var_name = HOSTNAME || \
+                $__var_name = GROUPS || \
+                $__var_name = PIPESTATUS || \
+                $__var_name = PWD || \
+                $__var_name = RANDOM || \
+                $__var_name = SHLVL || \
+                $__var_name = SECONDS || \
+                $__var_name = EPOCHREALTIME || \
+                $__var_name = EPOCHSECONDS \
+              ]]; then continue; fi
+
+          if [[ -z $__first ]]; then printf ',\n'; else __first=; fi
+
+          printf "    "
+          __escapeString "$__var_name"
+          printf ': {'
+
+          # FIXME: handle -i, -r, -n.
+          if [[ $type == -x ]]; then
+              printf '"type": "exported", "value": '
+              __escapeString "''${!__var_name}"
+          elif [[ $type == -- ]]; then
+              printf '"type": "var", "value": '
+              __escapeString "''${!__var_name}"
+          elif [[ $type == -a ]]; then
+              printf '"type": "array", "value": ['
+              local __first2=1
+              __var_name="$__var_name[@]"
+              for __i in "''${!__var_name}"; do
+                  if [[ -z $__first2 ]]; then printf ', '; else __first2=; fi
+                  __escapeString "$__i"
+                  printf ' '
+              done
+              printf ']'
+          elif [[ $type == -A ]]; then
+              printf '"type": "associative", "value": {\n'
+              local __first2=1
+              declare -n __var_name2="$__var_name"
+              for __i in "''${!__var_name2[@]}"; do
+                  if [[ -z $__first2 ]]; then printf ',\n'; else __first2=; fi
+                  printf "      "
+                  __escapeString "$__i"
+                  printf ": "
+                  __escapeString "''${__var_name2[$__i]}"
+              done
+              printf '\n    }'
+          else
+              printf '"type": "unknown"'
+          fi
+
+          printf "}"
+      done < <(printf "%s\n" "$__vars")
+      printf '\n  }\n}'
+  }
+
+  __escapeString() {
+      local __s="$1"
+      __s="''${__s//\\/\\\\}"
+      __s="''${__s//\"/\\\"}"
+      __s="''${__s//$'\n'/\\n}"
+      __s="''${__s//$'\r'/\\r}"
+      __s="''${__s//$'\t'/\\t}"
+      printf '"%s"' "$__s"
+  }
+
+  # In case of `__structuredAttrs = true;` the list of outputs is an associative
+  # array with a format like `outname => /nix/store/hash-drvname-outname`, so `__olist`
+  # must contain the array's keys (hence `''${!...[@]}`) in this case.
+  if [ -e .attrs.sh ]; then
+      __olist="''${!outputs[@]}"
+  else
+      __olist=$outputs
+  fi
+
+  for __output in $__olist; do
+      if [[ -z $__done ]]; then
+          __dumpEnv > ''${!__output}
+          __done=1
+      else
+          echo -n >> "''${!__output}"
+      fi
+  done
+''
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 510537aac9f3..72f3bddd17b7 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -478,6 +478,19 @@ in
 lib.extendDerivation
   validity.handled
   ({
+     # a recreation in Nix of the derivation produced by the cli when calling `nix develop`
+     # one can call `nix print-dev-env` from a script on this derivations output to enter shell
+     # in a non-interactive script, and is also a way to guarantee we capture the devshell as a
+     # a build dependency for such a script.
+     developDerivation = let
+       argContext = builtins.getContext (toString derivationArg.args);
+       getEnvSh = import ./get-env.sh.nix;
+    in
+      derivation (derivationArg // {
+        name = "${derivationArg.name}-env";
+        args = [(builtins.appendContext getEnvSh argContext)];
+      });
+
      # A derivation that always builds successfully and whose runtime
      # dependencies are the original derivations build time dependencies
      # This allows easy building and distributing of all derivations
