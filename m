From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] import-cargo-lock: nixpkgs-fmt
Date: Thu, 02 Sep 2021 01:51:24 +0000
Message-ID: <136434.patch.363c4178d9a2@nixpkgs.nixlore.dev>
In-Reply-To: <136434@nixpkgs.nixlore.dev>
References: <136434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136434/commits/363c4178d9a2df8f339b7c163af1dd5bc118a762
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/import-cargo-lock.nix | 56 +++++++++++--------
 1 file changed, 32 insertions(+), 24 deletions(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index 83f4e0df4f2d..4ac218df3221 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -5,7 +5,7 @@
   lockFile
 
   # Hashes for git dependencies.
-, outputHashes ? {}
+, outputHashes ? { }
 }:
 
 let
@@ -15,11 +15,11 @@ let
       parts = builtins.match ''git\+([^?]+)(\?rev=(.*))?#(.*)?'' src;
       rev = builtins.elemAt parts 2;
     in
-      if parts == null then null
-      else {
-        url = builtins.elemAt parts 0;
-        sha = builtins.elemAt parts 3;
-      } // lib.optionalAttrs (rev != null) { inherit rev; };
+    if parts == null then null
+    else {
+      url = builtins.elemAt parts 0;
+      sha = builtins.elemAt parts 3;
+    } // lib.optionalAttrs (rev != null) { inherit rev; };
 
   packages = (builtins.fromTOML (builtins.readFile lockFile)).package;
 
@@ -40,10 +40,12 @@ let
     builtins.map nameGitSha (builtins.filter (pkg: lib.hasPrefix "git+" pkg.source) depPackages)
   );
 
-  nameGitSha = pkg: let gitParts = parseGit pkg.source; in {
-    name = "${pkg.name}-${pkg.version}";
-    value = gitParts.sha;
-  };
+  nameGitSha = pkg:
+    let gitParts = parseGit pkg.source; in
+    {
+      name = "${pkg.name}-${pkg.version}";
+      value = gitParts.sha;
+    };
 
   # Convert the attrset provided through the `outputHashes` argument to a
   # a mapping from git commit SHA -> output hash.
@@ -53,13 +55,17 @@ let
   # workspace). By using the git commit SHA as a universal identifier,
   # the user does not have to specify the output hash for every package
   # individually.
-  gitShaOutputHash = lib.mapAttrs' (nameVer: hash:
-    let
-      unusedHash = throw "A hash was specified for ${nameVer}, but there is no corresponding git dependency.";
-      rev = namesGitShas.${nameVer} or unusedHash; in {
-      name = rev;
-      value = hash;
-    }) outputHashes;
+  gitShaOutputHash = lib.mapAttrs'
+    (nameVer: hash:
+      let
+        unusedHash = throw "A hash was specified for ${nameVer}, but there is no corresponding git dependency.";
+        rev = namesGitShas.${nameVer} or unusedHash;
+      in
+      {
+        name = rev;
+        value = hash;
+      })
+    outputHashes;
 
   # We can't use the existing fetchCrate function, since it uses a
   # recursive hash of the unpacked crate.
@@ -82,17 +88,18 @@ let
     let
       gitParts = parseGit pkg.source;
     in
-      if pkg.source == "registry+https://github.com/rust-lang/crates.io-index" then
+    if pkg.source == "registry+https://github.com/rust-lang/crates.io-index" then
       let
         crateTarball = fetchCrate pkg;
-      in runCommand "${pkg.name}-${pkg.version}" {} ''
+      in
+      runCommand "${pkg.name}-${pkg.version}" { } ''
         mkdir $out
         tar xf "${crateTarball}" -C $out --strip-components=1
 
         # Cargo is happy with largely empty metadata.
         printf '{"files":{},"package":"${pkg.checksum}"}' > "$out/.cargo-checksum.json"
       ''
-      else if gitParts != null then
+    else if gitParts != null then
       let
         missingHash = throw ''
           No hash was found while vendoring the git dependency ${pkg.name}-${pkg.version}. You can add
@@ -111,7 +118,8 @@ let
           inherit (gitParts) url;
           rev = gitParts.sha; # The commit SHA is always available.
         };
-      in runCommand "${pkg.name}-${pkg.version}" {} ''
+      in
+      runCommand "${pkg.name}-${pkg.version}" { } ''
         tree=${tree}
         if grep --quiet '\[workspace\]' "$tree/Cargo.toml"; then
           # If the target package is in a workspace, find the crate path
@@ -141,9 +149,9 @@ let
         replace-with = "vendored-sources"
         EOF
       ''
-      else throw "Cannot handle crate source: ${pkg.source}";
+    else throw "Cannot handle crate source: ${pkg.source}";
 
-  vendorDir = runCommand "cargo-vendor-dir" {} ''
+  vendorDir = runCommand "cargo-vendor-dir" { } ''
     mkdir -p $out/.cargo
 
     ln -s ${lockFile} $out/Cargo.lock
@@ -172,4 +180,4 @@ let
     done
   '';
 in
-  vendorDir
+vendorDir
