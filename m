From: "yangqihuang" <yangqihuang@moonton.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rkdeveloptool: fix build on darwin
Date: Thu, 16 Jun 2022 13:03:55 +0000
Message-ID: <177879.patch.ca260597ca28@nixpkgs.nixlore.dev>
In-Reply-To: <177879@nixpkgs.nixlore.dev>
References: <177879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177879/commits/ca260597ca28818209ade2fc5ef104765331223b
X-GitHub-Login: hyqhyq3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/rkdeveloptool/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/rkdeveloptool/default.nix b/pkgs/misc/rkdeveloptool/default.nix
index 517a8cc65328..ca7ab220ec7a 100644
--- a/pkgs/misc/rkdeveloptool/default.nix
+++ b/pkgs/misc/rkdeveloptool/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
   buildInputs = [ libusb1 ];
 
   # main.cpp:1568:36: error: '%s' directive output may be truncated writing up to 557 bytes into a region of size 5
-  CPPFLAGS = "-Wno-error=format-truncation";
+  CPPFLAGS = lib.optional stdenv.cc.isGNU ["-Wno-error=format-truncation"];
 
   meta = with lib; {
     homepage = "https://github.com/rockchip-linux/rkdeveloptool";
