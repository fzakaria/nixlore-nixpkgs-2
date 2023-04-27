From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper should respect positional arguments after end of options
Date: Thu, 27 Apr 2023 03:32:30 +0000
Message-ID: <228136.c1524606139@nixpkgs.nixlore.dev>
In-Reply-To: <228136@nixpkgs.nixlore.dev>
References: <228136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228136#issuecomment-1524606139
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@expipiplus1 Sounds good to me!

I think none of the other loops should need to worry about the extra positional args; as per [this](https://github.com/llvm/llvm-project/commit/ed1d07282cc9d8e4c25d585e03e5c8a1b6f63a74), only files are allowed after `--`. The purity check _may_ wish to inspect these files but IIRC today it doesn't look at bare files unless they're preceded by `-I/` or `-I ` or such:
https://github.com/NixOS/nixpkgs/blob/3d53723112c6045bd6534ebeb536056fec5a16f8/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L80-L107

---

I threw together a quick patch (untested):
```patch
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index cf9a351f395..c572e49b1d1 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -33,6 +33,7 @@ cInclude=1
 expandResponseParams "$@"
 linkType=$(checkLinkType "${params[@]}")
 
+declare -ag positionalArgs=()
 declare -i n=0
 nParams=${#params[@]}
 while (( "$n" < "$nParams" )); do
@@ -52,6 +53,16 @@ while (( "$n" < "$nParams" )); do
                 c++*) isCxx=1 ;;
             esac
             ;;
+        --) # Everything else is positional args!
+            # See: https://github.com/llvm/llvm-project/commit/ed1d07282cc9d8e4c25d585e03e5c8a1b6f63a74
+
+            # Any positional arg (i.e. any argument after `--`) will be
+            # interpreted as a "non flag" arg:
+            if [[ -v "params[$n]" ]]; then nonFlagArgs=1; fi
+
+            params=("${params[@]:0:$n}")
+            positionalArgs=("${params[@]:$n}")
+            ;;
         -?*) ;;
         *) nonFlagArgs=1 ;; # Includes a solitary dash (`-`) which signifies standard input; it is not a flag
     esac
@@ -205,6 +216,12 @@ if [ "$cc1" = 1 ]; then
   extraBefore=()
 fi
 
+# Finally, if we got any positional args, append them to `extraAfter`
+# now:
+if [[ "${#positionalArgs[@]}" -gt 0 ]]; then
+    extraAfter+=(-- "${positionalArgs[@]}")
+fi
+
 # Optionally print debug info.
 if (( "${NIX_DEBUG:-0}" >= 1 )); then
     # Old bash workaround, see ld-wrapper for explanation.
```
I'll try it out/add some cc-wrapper tests/open a PR once I get back to a computer — unless you beat me to it! :slightly_smiling_face:
