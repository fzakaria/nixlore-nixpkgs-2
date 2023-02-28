From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] SDL2_2_24: init at 2.24.2
Date: Tue, 28 Feb 2023 15:57:37 +0000
Message-ID: <218824.patch.7668b25ad18f@nixpkgs.nixlore.dev>
In-Reply-To: <218824@nixpkgs.nixlore.dev>
References: <218824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218824/commits/7668b25ad18f5beaee974e840cbe4361b5260124
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/SDL2/2_24.nix | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/libraries/SDL2/2_24.nix

diff --git a/pkgs/development/libraries/SDL2/2_24.nix b/pkgs/development/libraries/SDL2/2_24.nix
new file mode 100644
index 000000000000..c6b7d98def04
--- /dev/null
+++ b/pkgs/development/libraries/SDL2/2_24.nix
@@ -0,0 +1,14 @@
+{ fetchFromGitHub
+, SDL2
+}:
+
+SDL2.overrideAttrs(oa: rec {
+  version = "2.24.2";
+
+  src = fetchFromGitHub {
+    owner = "libsdl-org";
+    repo = "SDL";
+    rev = "refs/tags/release-${version}";
+    hash = "sha256-DABzMQLVI/lnjijq0XJtZYUtMKX7E0WtFQCcnUXMZnY=";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e11e19ea3138..c53847a66ea3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23286,6 +23286,8 @@ with pkgs;
   SDL2 = callPackage ../development/libraries/SDL2 {
     inherit (darwin.apple_sdk.frameworks) AudioUnit Cocoa CoreAudio CoreServices ForceFeedback OpenGL;
   };
+  # SDL2_2_24 pinned for pygame
+  SDL2_2_24 = callPackage ../development/libraries/SDL2/2_24.nix { };
 
   SDL2_image = callPackage ../development/libraries/SDL2_image {
     inherit (darwin.apple_sdk.frameworks) Foundation;
