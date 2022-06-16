From: "sauricat" <linshu1729@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] asusctl: init
Date: Thu, 16 Jun 2022 22:13:36 +0000
Message-ID: <177940.patch.d9a58e577b11@nixpkgs.nixlore.dev>
In-Reply-To: <177940@nixpkgs.nixlore.dev>
References: <177940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177940/commits/d9a58e577b11a01a25e04922a81c32c759e1db4a
X-GitHub-Login: sauricat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  6 +++++
 pkgs/tools/system/asusctl/default.nix | 36 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 3 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/system/asusctl/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 534405fdfc8d..7815cdbe24d3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11416,6 +11416,12 @@
     githubId = 695473;
     name = "Sascha Grunert";
   };
+  sauricat = {
+    email = "linshu1729@protonmail.com";
+    github = "sauricat";
+    githubId = 3533655;
+    name = "Shu Lin";
+  };
   sauyon = {
     email = "s@uyon.co";
     github = "sauyon";
diff --git a/pkgs/tools/system/asusctl/default.nix b/pkgs/tools/system/asusctl/default.nix
new file mode 100644
index 000000000000..6409485a8728
--- /dev/null
+++ b/pkgs/tools/system/asusctl/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, fetchFromGitLab
+, fetchpatch
+, rustPlatform
+, pkg-config
+, udev
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "asusctl";
+  version = "git-3cd6eb";
+  src = fetchFromGitLab {
+    owner = "asus-linux";
+    repo = pname;
+    rev = "3cd6eb13a95992db9a0c7d1d5dc441ab292205c7";
+    sha256 = "sha256-sA/ZbqPsctMd5sCjWd0i22KCA/TqSMMVAEVKWFlZyWM=";
+  };
+  cargoHash = "sha256-LbzULOU6osoK52KUMyNHMbAgqaOYDk2z1UhZ8PCR28U=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ udev ];
+
+  postInstall = ''
+    make install INSTALL_PROGRAM=true DESTDIR=$out prefix=
+  '';
+
+  meta = {
+    description = "Control utility for ASUS ROG";
+    longDescription = ''
+      asusd is a utility for Linux to control many aspects of various ASUS
+      laptops but can also be used with non-asus laptops with reduced features.
+    '';
+    homepage = "https://asus-linux.org";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ sauricat ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f605f09da90..79b761033bd6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -233,6 +233,8 @@ with pkgs;
 
   astrolog = callPackage ../applications/science/astronomy/astrolog { };
 
+  asusctl = callPackage ../tools/system/asusctl { };
+
   atkinson-hyperlegible = callPackage ../data/fonts/atkinson-hyperlegible { };
 
   atuin = callPackage ../tools/misc/atuin {
