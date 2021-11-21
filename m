From: "Tim Zook" <tim@zookatron.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sublime-merge: add libcurl to application library path
Date: Sun, 21 Nov 2021 22:07:08 +0000
Message-ID: <146934.patch.f54a5ac168da@nixpkgs.nixlore.dev>
In-Reply-To: <146934@nixpkgs.nixlore.dev>
References: <146934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146934/commits/f54a5ac168da2debc4a30fbe0d467f01f600a11d
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/146635
---
 pkgs/applications/version-management/sublime-merge/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/sublime-merge/common.nix b/pkgs/applications/version-management/sublime-merge/common.nix
index cb78411527d3..deb79cfdf9c5 100644
--- a/pkgs/applications/version-management/sublime-merge/common.nix
+++ b/pkgs/applications/version-management/sublime-merge/common.nix
@@ -17,7 +17,7 @@ let
   archSha256 = sha256;
   arch = "x64";
 
-  libPath = lib.makeLibraryPath [ xorg.libX11 glib gtk3 cairo pango ];
+  libPath = lib.makeLibraryPath [ xorg.libX11 glib gtk3 cairo pango curl.out ];
   redirects = [ "/usr/bin/pkexec=${pkexecPath}" "/bin/true=${coreutils}/bin/true" ];
 in let
   binaryPackage = stdenv.mkDerivation {
