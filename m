From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] haskellPackages.git-annex: patch for aeson 2.0 compat
Date: Fri, 18 Feb 2022 17:25:58 +0000
Message-ID: <160733.patch.1943fe6bb246@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733/commits/1943fe6bb24631dc884dbd47d33ea5c7019d9857
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix    | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8e8eab69a673..8400e79c7e8e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -88,7 +88,7 @@ self: super: {
       name = "git-annex-${super.git-annex.version}-src";
       url = "git://git-annex.branchable.com/";
       rev = "refs/tags/" + super.git-annex.version;
-      sha256 = "11idvicisp4wnw15lk7f9fs0kqpssngs1j8f98050f3jrqsccj0j";
+      sha256 = "1f656rcc6z3jp1n7hh4bczj3inahg1asayxc93vzk3im28a8gr2f";
       # delete android and Android directories which cause issues on
       # darwin (case insensitive directory). Since we don't need them
       # during the build process, we can delete it to prevent a hash
@@ -98,6 +98,21 @@ self: super: {
       '';
     };
 
+    patches = drv.patches or [] ++ [
+      # Intermediate, inconsequential patch we need to add so the next one applies
+      (pkgs.fetchpatch {
+        name = "git-annex-enable-package-imports.patch";
+        url = "https://git.joeyh.name/index.cgi/git-annex.git/patch/?id=952664641a38ee4da940c1bb8f1bf6c3e699137f";
+        sha256 = "0ablfa5jh98rgpx9wd0kgjdr6j1vyqygfnsisvn45dh7f3svkhx9";
+      })
+      # Allows compilation with aeson >= 2.0, submitted upstream as well
+      (pkgs.fetchpatch {
+        name = "git-annex-aeson-2.0.patch";
+        url = "https://git.joeyh.name/index.cgi/git-annex.git/patch/?id=ca596e7c54ed08e2bec3b6b3e669ccf5ded9aff8";
+        sha256 = "18m164xwx6axw50bm2c833772rqcyqk3aqzap2pzawbb5d024ss6";
+      })
+    ];
+
     # Git annex provides a restricted login shell. Setting
     # passthru.shellPath here allows a user's login shell to be set to
     # `git-annex-shell` by making `shell = haskellPackages.git-annex`.
