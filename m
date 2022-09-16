From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlhax: init at unstable-2022-04-17
Date: Fri, 16 Sep 2022 10:11:33 +0000
Message-ID: <191475.patch.472e60261abd@nixpkgs.nixlore.dev>
In-Reply-To: <191475@nixpkgs.nixlore.dev>
References: <191475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191475/commits/472e60261abd83ce729138dfc639aeb063198104
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add wlhax, a terminal based wayland proxy which exposes the wayland
interface messages.
---
 pkgs/development/tools/wlhax/default.nix | 26 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/tools/wlhax/default.nix

diff --git a/pkgs/development/tools/wlhax/default.nix b/pkgs/development/tools/wlhax/default.nix
new file mode 100644
index 000000000000..ca5d289420ad
--- /dev/null
+++ b/pkgs/development/tools/wlhax/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, buildGoModule
+, fetchFromSourcehut
+}:
+
+buildGoModule rec {
+  pname = "wlhax";
+  version = "unstable-2022-04-17";
+
+  src = fetchFromSourcehut {
+    owner = "~kennylevinsen";
+    repo = "wlhax";
+    rev = "a8e83a4dc1c0c4ebf7bd2f3103abae2d148941f9";
+    sha256 = "sha256-1sCS4HKmegiwjdCF+vYH/yyBFpxblZeld6aQxflCm8Q=";
+  };
+
+  vendorSha256 = "sha256-1zAKVg+l1frdE+PYgc0sjjQ+v/OJa9b7leikPwbDl3o=";
+
+  meta = with lib; {
+    description = "Wayland proxy that monitors and displays various application state, such as the current surface tree, in a nice little TUI.";
+    homepage = "https://git.sr.ht/~kennylevinsen/wlhax";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ emantor ];
+    mainProgram = "wl_hax";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c094df38748b..954a1f1017bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3441,6 +3441,8 @@ with pkgs;
 
   wl-mirror = callPackage ../tools/wayland/wl-mirror { };
 
+  wlhax = callPackage ../development/tools/wlhax { };
+
   wlogout = callPackage ../tools/wayland/wlogout { };
 
   wlopm = callPackage ../tools/wayland/wlopm { };
