From: "Gabriel" <68819302+obsidianical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] packaged jonaburgs picom fork
Date: Mon, 06 Jun 2022 19:51:22 +0000
Message-ID: <176610.patch.2892d2579d76@nixpkgs.nixlore.dev>
In-Reply-To: <176610@nixpkgs.nixlore.dev>
References: <176610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176610/commits/2892d2579d7640e264ed79a01cdd4bbf3fefcaa8
X-GitHub-Login: schrottkatze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/picom/picom-jonaburg.nix        | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/applications/window-managers/picom/picom-jonaburg.nix

diff --git a/pkgs/applications/window-managers/picom/picom-jonaburg.nix b/pkgs/applications/window-managers/picom/picom-jonaburg.nix
new file mode 100644
index 000000000000..0699a3647dfc
--- /dev/null
+++ b/pkgs/applications/window-managers/picom/picom-jonaburg.nix
@@ -0,0 +1,13 @@
+{ picom, lib, fetchFromGitHub }:
+
+picom.overrideAttrs (oldAttrs: rec {
+  pname = "picom-jonaburg";
+  version = "1.0";
+  src = fetchFromGitHub {
+    owner = "jonaburg";
+    repo = "picom";
+    rev = "e3c19cd7d1108d114552267f302548c113278d45";
+    sha256 = "4voCAYd0fzJHQjJo4x3RoWz5l3JJbRvgIXn1Kg6nz6Y=";
+  };
+  meta.description = "A Picom fork with some animations.";
+})
