From: "Alex Plotnick" <afp@mukn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] gerbilPackages-unstable.ftw: init at 2021-07-30
Date: Fri, 26 Feb 2021 09:47:41 +0000
Message-ID: <114449.patch.9bbcf47c7506@nixpkgs.nixlore.dev>
In-Reply-To: <114449@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449/commits/9bbcf47c750684fd2bfeeda69b537448fd911660
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gerbil/ftw.nix     | 27 +++++++++++++++++++
 .../compilers/gerbil/gerbil-support.nix       |  2 +-
 2 files changed, 28 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/compilers/gerbil/ftw.nix

diff --git a/pkgs/development/compilers/gerbil/ftw.nix b/pkgs/development/compilers/gerbil/ftw.nix
new file mode 100644
index 000000000000..af791fa98df8
--- /dev/null
+++ b/pkgs/development/compilers/gerbil/ftw.nix
@@ -0,0 +1,27 @@
+{ lib, fetchFromGitHub, gerbilPackages, ... }:
+
+{
+  pname = "ftw";
+  version = "unstable-2021-07-30";
+  git-version = "a3686c6";
+  softwareName = "FTW: For The Web!";
+  gerbil-package = "drewc/smug";
+
+  gerbilInputs = with gerbilPackages; [ gerbil-utils ];
+
+  pre-src = {
+    fun = fetchFromGitHub;
+    owner = "drewc";
+    repo = "ftw";
+    rev = "a3686c6909e9f1490ea0bab5d8b34f97932a8b6b";
+    sha256 = "0b4ycrgv4kzsyd4ylad4xzrjfg4hnmbjbdjsr6dixdk3cj8mgxz7";
+  };
+
+  meta = with lib; {
+    description = "Simple web handlers for Gerbil Scheme";
+    homepage    = "https://github.com/drewc/ftw";
+    license     = licenses.mit;
+    platforms   = platforms.unix;
+    maintainers = with maintainers; [ fare ];
+  };
+}
diff --git a/pkgs/development/compilers/gerbil/gerbil-support.nix b/pkgs/development/compilers/gerbil/gerbil-support.nix
index 241a425f2135..b775e6032288 100644
--- a/pkgs/development/compilers/gerbil/gerbil-support.nix
+++ b/pkgs/development/compilers/gerbil/gerbil-support.nix
@@ -7,7 +7,7 @@ selfPop (gerbil-support: with gerbil-support; {
   inherit POP;
 
   prePackages-unstable =
-    let pks = [ ./gerbil-libp2p.nix ./smug-gerbil.nix
+    let pks = [ ./gerbil-libp2p.nix ./smug-gerbil.nix ./ftw.nix
                 ./gerbil-utils.nix ./gerbil-crypto.nix ./gerbil-poo.nix
                 ./gerbil-persist.nix ./gerbil-ethereum.nix ];
         call = pkg: callPackage pkg (unpop prePackage-defaults);
