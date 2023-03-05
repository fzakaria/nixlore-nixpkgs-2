From: "Jade" <obsidianical@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] karton: init at 2.0.0
Date: Sun, 05 Mar 2023 18:06:47 +0000
Message-ID: <219719.patch.bd167f7345cc@nixpkgs.nixlore.dev>
In-Reply-To: <219719@nixpkgs.nixlore.dev>
References: <219719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219719/commits/bd167f7345cc6b73a21c83ee221db6d427aaaa45
X-GitHub-Login: schrottkatze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jade <git@schrottkatze.de>
---
 maintainers/maintainer-list.nix |  6 ++++++
 pkgs/servers/karton/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 3 files changed, 32 insertions(+)
 create mode 100644 pkgs/servers/karton/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 94e3737b2459..1971d601966a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13292,6 +13292,12 @@
     githubId = 5104601;
     name = "schnusch";
   };
+  schrottkatze = {
+    email = "contact-nixpkgs@schrottkatze.de";
+    github = "obsidianical";
+    matrix = "@obsidianical:matrix.org";
+    name = "Schrottkatze";
+  };
   sciencentistguy = {
     email = "jamie@quigley.xyz";
     name = "Jamie Quigley";
diff --git a/pkgs/servers/karton/default.nix b/pkgs/servers/karton/default.nix
new file mode 100644
index 000000000000..04a6083bde2e
--- /dev/null
+++ b/pkgs/servers/karton/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, rustPlatform
+, fetchCrate
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "karton";
+  version = "2.0.0";
+
+  # GitHub sources do not have Cargo.lock
+  src = fetchCrate {
+    inherit pname version;
+    sha256 = "sha256-dBMRgIu1uMe+YNuKO21hziKKoWSF2ha/2pDedrX67W8=";
+  };
+
+  cargoSha256 = "sha256-MzRpLGHDtF1PumS0L1H26EH257PZnTPNw/8Fip3FTn4=";
+
+  meta = with lib; {
+    description = "A lightweight pastebin application written in rust. Forked from MicroBin.";
+    homepage = "https://gitlab.com/obsidianical/microbin";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ schrottkatze ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04074f2a09e7..c142cc6b1b43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24788,6 +24788,8 @@ with pkgs;
 
   kapowbang = callPackage ../servers/kapowbang { };
 
+  karton = callPackage ../servers/karton { };
+
   keycloak = callPackage ../servers/keycloak { };
 
   knot-dns = callPackage ../servers/dns/knot-dns { };
