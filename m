From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip: add stripExclude
Date: Fri, 03 Mar 2023 10:09:53 +0000
Message-ID: <218783.c1453283401@nixpkgs.nixlore.dev>
In-Reply-To: <218783@nixpkgs.nixlore.dev>
References: <218783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218783#issuecomment-1453283401
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fairly confidently test by setting (in the buildRustCrate invocation):

```
nativeBuildInputs = [
  (pkgs.makeSetupHook { name = "stripFixed"; } ../../../nix/nixpkgs/pkgs/build-support/setup-hooks/strip.sh)
];
stripExcludeExtensions = ["rlib"];
```

And modifying the script so that instead of adding a new hook, it overwrites the `stripDirs` function used by the original hook:

```diff
$ git diff
diff --git pkgs/build-support/setup-hooks/strip.sh pkgs/build-support/setup-hooks/strip.sh
index 42c725912f8..eb35d8b5fe9 100644
--- pkgs/build-support/setup-hooks/strip.sh
+++ pkgs/build-support/setup-hooks/strip.sh
@@ -1,6 +1,6 @@
 # This setup hook strips libraries and executables in the fixup phase.

-fixupOutputHooks+=(_doStrip)
+fixupOutputHooks+=(_overwriteStrip)

 _doStrip() {
     # We don't bother to strip build platform code because it shouldn't make it
@@ -44,6 +44,7 @@ _doStrip() {
     done
 }

+_overwriteStrip() {
 stripDirs() {
     local cmd="$1"
     local ranlibCmd="$2"
@@ -77,3 +78,4 @@ stripDirs() {
         find $paths -name '*.a' -type f -exec $ranlibCmd '{}' \; 2>/dev/null
     fi
 }
+}
```

With that, the example builds without needing to fully disable stripping 🎉
