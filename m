From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixpkgs-basic-release-checks: use packages-config.nix
Date: Wed, 26 Jan 2022 16:02:49 +0000
Message-ID: <156870.patch.a5f117d5f2b0@nixpkgs.nixlore.dev>
In-Reply-To: <156870@nixpkgs.nixlore.dev>
References: <156870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156870/commits/a5f117d5f2b0b26b116aa37da33c9ef2b0241cef
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also factors out some flags and fixes a bug where the output of nix-env
isn't printed
---
 .../nixpkgs-basic-release-checks.nix          | 48 +++++++++----------
 1 file changed, 22 insertions(+), 26 deletions(-)

diff --git a/pkgs/top-level/nixpkgs-basic-release-checks.nix b/pkgs/top-level/nixpkgs-basic-release-checks.nix
index 441f9b33823b..5d0f29f5fd18 100644
--- a/pkgs/top-level/nixpkgs-basic-release-checks.nix
+++ b/pkgs/top-level/nixpkgs-basic-release-checks.nix
@@ -6,7 +6,6 @@ pkgs.runCommand "nixpkgs-release-checks" { src = nixpkgs; buildInputs = [nix]; }
     export NIX_STORE_DIR=$TMPDIR/store
     export NIX_STATE_DIR=$TMPDIR/state
     export NIX_PATH=nixpkgs=$TMPDIR/barf.nix
-    opts=(--option build-users-group "")
     nix-store --init
 
     echo 'abort "Illegal use of <nixpkgs> in Nixpkgs."' > $TMPDIR/barf.nix
@@ -26,26 +25,35 @@ pkgs.runCommand "nixpkgs-release-checks" { src = nixpkgs; buildInputs = [nix]; }
     for platform in ${pkgs.lib.concatStringsSep " " supportedSystems}; do
         header "checking Nixpkgs on $platform"
 
+        opts=(
+            --show-trace
+            -f '<src>'
+            --argstr system "$platform"
+            --arg config 'import <src/pkgs/top-level/packages-config.nix>'
+            --option experimental-features 'no-url-literals'
+            --option build-users-group ""
+            --query --available
+            --system --drv-path
+        )
+
         # To get a call trace; see https://nixos.org/manual/nixpkgs/stable/#function-library-lib.trivial.warn
         # Relies on impure eval
         export NIX_ABORT_ON_WARN=true
 
-        nix-env -f $src \
-            --show-trace --argstr system "$platform" \
-            --arg config '{ allowAliases = false; }' \
-            --option experimental-features 'no-url-literals' \
-            -qa --drv-path --system-filter \* --system \
-            "''${opts[@]}" 2> eval-warnings.log > packages1
+        nix-env -I src="$src" "''${opts[@]}" > packages1 2> eval-warnings.log || true
+
+        # Catch any trace calls not caught by NIX_ABORT_ON_WARN (lib.warn)
+        if [[ -s eval-warnings.log ]]; then
+            cat eval-warnings.log
+            echo "Nixpkgs on $platform evaluated with warnings, aborting"
+            exit 1
+        fi
+        rm eval-warnings.log
 
         s1=$(sha1sum packages1 | cut -c1-40)
         echo $s1
 
-        nix-env -f $src2 \
-            --show-trace --argstr system "$platform" \
-            --arg config '{ allowAliases = false; }' \
-            --option experimental-features 'no-url-literals' \
-            -qa --drv-path --system-filter \* --system \
-            "''${opts[@]}" > packages2
+        nix-env -I src="$src2" "''${opts[@]}" > packages2
 
         s2=$(sha1sum packages2 | cut -c1-40)
 
@@ -55,19 +63,7 @@ pkgs.runCommand "nixpkgs-release-checks" { src = nixpkgs; buildInputs = [nix]; }
             exit 1
         fi
 
-        # Catch any trace calls not caught by NIX_ABORT_ON_WARN (lib.warn)
-        if [ -s eval-warnings.log ]; then
-            echo "Nixpkgs on $platform evaluated with warnings, aborting"
-            exit 1
-        fi
-        rm eval-warnings.log
-
-        nix-env -f $src \
-            --show-trace --argstr system "$platform" \
-            --arg config '{ allowAliases = false; }' \
-            --option experimental-features 'no-url-literals' \
-            -qa --drv-path --system-filter \* --system --meta --xml \
-            "''${opts[@]}" > /dev/null
+        nix-env -I src="$src" "''${opts[@]}" --meta --xml > /dev/null
     done
 
     touch $out
