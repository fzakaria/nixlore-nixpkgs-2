From: "Mikael Fangel" <34864484+MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] slurm: init at 0.4.4
Date: Thu, 28 Sep 2023 19:05:51 +0000
Message-ID: <257885.patch.fe92ce517f0a@nixpkgs.nixlore.dev>
In-Reply-To: <257885@nixpkgs.nixlore.dev>
References: <257885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257885/commits/fe92ce517f0ae47f63c04f8a0732b40d59a70d83
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestions from code review

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>

Update pkgs/by-name/sl/slurm-nm/package.nix

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
(cherry picked from commit 3dbd37f5ecb7f6ee1cad12e3348502bf27da9fc7)
---
 maintainers/maintainer-list.nix      |  4 ++--
 pkgs/by-name/sl/slurm-nm/package.nix | 32 ++++++++++++++++++++++++++++
 2 files changed, 34 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/sl/slurm-nm/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c9ba376fa2a2..21754c44f1f7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10445,8 +10445,8 @@
   mikaelfangel = {
     email = "nixpkgs.bottle597@passfwd.com";
     github = "MikaelFangel";
-    githubID = "34864484";
-    name = "Mikael Fangel"
+    githubId = 34864484;
+    name = "Mikael Fangel";
   };
   mikefaille = {
     email = "michael@faille.io";
diff --git a/pkgs/by-name/sl/slurm-nm/package.nix b/pkgs/by-name/sl/slurm-nm/package.nix
new file mode 100644
index 000000000000..57d801892c7e
--- /dev/null
+++ b/pkgs/by-name/sl/slurm-nm/package.nix
@@ -0,0 +1,32 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, pkg-config
+, meson
+, ncurses
+, ninja
+}:
+
+stdenv.mkDerivation rec {
+  pname = "slurm";
+  version = "0.4.4";
+
+  src = fetchFromGitHub {
+    owner = "mattthias";
+    repo = "slurm";
+    rev = "upstream/${version}";
+    hash = "sha256-w77SIXFctMwwNw9cQm0HQaEaMs/5NXQjn1LpvkpCCB8=";
+  };
+
+  nativeBuildInputs = [ pkg-config meson ninja ];
+  buildInputs = [ ncurses ];
+
+  meta = with lib; {
+    description = "A generic network load monitor";
+    homepage = "https://github.com/mattthias/slurm";
+    license = licenses.gpl2Plus;
+    platforms = with platforms; [ "x86_64-linux" ];
+    maintainers = with maintainers; [ mikaelfangel ];
+    mainProgram = "slurm";
+  };
+}
