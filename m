From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dum: init at 0.1.19
Date: Sun, 25 Sep 2022 23:13:47 +0000
Message-ID: <192970.patch.eb687f6a2760@nixpkgs.nixlore.dev>
In-Reply-To: <192970@nixpkgs.nixlore.dev>
References: <192970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192970/commits/eb687f6a27608d7c1a117805ee162b908129dded
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/dum/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/tools/dum/default.nix

diff --git a/pkgs/development/tools/dum/default.nix b/pkgs/development/tools/dum/default.nix
new file mode 100644
index 000000000000..f9683f2e821f
--- /dev/null
+++ b/pkgs/development/tools/dum/default.nix
@@ -0,0 +1,23 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dum";
+  version = "0.1.19";
+
+  src = fetchFromGitHub {
+    owner = "egoist";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0rnm59zhpaa8nbbh6rh53svnlb484q1k6s4wc4w9516b18xhmkca";
+  };
+
+  cargoSha256 = "sha256-aMx4xfWYiiz5TY/CVCogZ3WNR6md77jb8RKhhVwqeto=";
+
+  meta = with lib; {
+    description = "An npm scripts runner written in Rust";
+    homepage = "https://github.com/egoist/dum";
+    changelog = "https://github.com/egoist/dum/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ figsoda ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a47449477019..0d4ae94bfa5d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3736,6 +3736,8 @@ with pkgs;
 
   duf = callPackage ../tools/misc/duf { };
 
+  dum = callPackage ../development/tools/dum { };
+
   inherit (ocaml-ng.ocamlPackages_4_10) dune_1;
   inherit (ocamlPackages) dune_2 dune_3 dune-release;
 
