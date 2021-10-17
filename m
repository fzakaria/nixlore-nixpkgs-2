From: "YizhePKU" <yizhe@pku.edu.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flameshot: 0.10.1 -> unstable-2021-10-17
Date: Sun, 17 Oct 2021 11:11:00 +0000
Message-ID: <141976.patch.07328e8ebda0@nixpkgs.nixlore.dev>
In-Reply-To: <141976@nixpkgs.nixlore.dev>
References: <141976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141976/commits/07328e8ebda05acb3a333e081b649d2540ed205c
X-GitHub-Login: yizhepku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update fixes two problems:

1. autostart sometimes doesn't work in NixOS (fixed in upstream)
2. desktop file points to /usr/bin/flameshot instead of just flameshot
   (fixed by adding an extra cmake option)
---
 pkgs/tools/misc/flameshot/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/flameshot/default.nix b/pkgs/tools/misc/flameshot/default.nix
index e2e066fd8903..0688e281e1ae 100644
--- a/pkgs/tools/misc/flameshot/default.nix
+++ b/pkgs/tools/misc/flameshot/default.nix
@@ -10,13 +10,13 @@
 
 mkDerivation rec {
   pname = "flameshot";
-  version = "0.10.1";
+  version = "unstable-2021-10-17";
 
   src = fetchFromGitHub {
     owner = "flameshot-org";
     repo = "flameshot";
-    rev = "v${version}";
-    sha256 = "1ncknjayl6am740f49g0lc28z1zsifbicxz1j1kwps3ksj15nl7a";
+    rev = "7977cbb52c2d785abd0d85d9df5991e8f7cae441";
+    sha256 = "1dljxin5zvlzwzdvggn6kf9q08wawlqcfk29kxwcjflx3279fnmr";
   };
 
   passthru = {
@@ -28,6 +28,8 @@ mkDerivation rec {
   nativeBuildInputs = [ cmake qttools qtsvg ];
   buildInputs = [ qtbase ];
 
+  cmakeFlags = [ "-DUSE_LAUNCHER_ABSOLUTE_PATH:BOOL=OFF" ];
+
   meta = with lib; {
     description = "Powerful yet simple to use screenshot software";
     homepage = "https://github.com/flameshot-org/flameshot";
