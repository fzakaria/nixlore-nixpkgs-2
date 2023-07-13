From: "ppenguin" <hieronymusv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix for wayland
Date: Thu, 13 Jul 2023 15:43:43 +0000
Message-ID: <243299.patch.2ec28658b5de@nixpkgs.nixlore.dev>
In-Reply-To: <243299@nixpkgs.nixlore.dev>
References: <243299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243299/commits/2ec28658b5de690841a4e433223fb13b1c8f83c8
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/vimiv-qt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/vimiv-qt/default.nix b/pkgs/applications/graphics/vimiv-qt/default.nix
index 1b0b2a1516f0..bf639c66fa0b 100644
--- a/pkgs/applications/graphics/vimiv-qt/default.nix
+++ b/pkgs/applications/graphics/vimiv-qt/default.nix
@@ -18,7 +18,7 @@ python3.pkgs.buildPythonApplication rec {
 
   nativeBuildInputs = [ installShellFiles qt5.wrapQtAppsHook python3.pkgs.setuptools ];
 
-  propagatedBuildInputs = with python3.pkgs; [ pyqt5 py3exiv2 qt5.qtsvg ];
+  propagatedBuildInputs = with python3.pkgs; [ pyqt5 py3exiv2 qt5.qtsvg ] ++ (with pkgs; [ qt5.qtwayland ]);
 
   postInstall = ''
     install -Dm644 misc/vimiv.desktop $out/share/applications/vimiv.desktop
