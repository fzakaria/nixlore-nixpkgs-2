From: "DavidCromp" <davidcrompton1192@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] d2lang: Init 0.1.4
Date: Mon, 09 Jan 2023 21:45:11 +0000
Message-ID: <209951.patch.4efa29835e7a@nixpkgs.nixlore.dev>
In-Reply-To: <209951@nixpkgs.nixlore.dev>
References: <209951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209951/commits/4efa29835e7a2f446010c7f6c62667a1abc28492
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/d2lang/default.nix | 17 +++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/d2lang/default.nix

diff --git a/pkgs/development/d2lang/default.nix b/pkgs/development/d2lang/default.nix
new file mode 100644
index 000000000000..022bbb18c091
--- /dev/null
+++ b/pkgs/development/d2lang/default.nix
@@ -0,0 +1,17 @@
+{ fetchFromGitHub
+, buildGoModule
+}:
+
+buildGoModule rec {
+  pname = "d2lang";
+  # 0.1.4 is broken w/ Dagre
+  version = "0.1.4-2023-01-05";
+  src = fetchFromGitHub {
+    owner = "terrastruct";
+    repo = "d2";
+    rev = "80892f9ff9317b709d7176a6bffbbd4ca92bf9a3";
+    sha256 = "nG4elO7yA58XXCs74Y1CPulYcr7OfeaEA9N7Bfa/X0Y=";
+  };
+  vendorHash = "sha256-t94xCNteYRpbV2GzrD4ppD8xfUV1HTJPkipEzr36CaM=";
+  doCheck = false;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c217d816e51..c4f34b843764 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6798,6 +6798,8 @@ with pkgs;
 
   d2 = callPackage ../tools/text/d2 { };
 
+  d2lang = callPackage ../development/d2lang { };
+
   easeprobe = callPackage ../tools/misc/easeprobe { };
 
   emscripten = callPackage ../development/compilers/emscripten {
