From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] socklog: mark not broken on darwin
Date: Mon, 03 Apr 2023 11:18:09 +0000
Message-ID: <224463.patch.fe39b694d24a@nixpkgs.nixlore.dev>
In-Reply-To: <224463@nixpkgs.nixlore.dev>
References: <224463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224463/commits/fe39b694d24ac2016e1163878f4761dbcd43ffc3
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May not be very useful, but it works just fine.
---
 pkgs/tools/system/socklog/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/system/socklog/default.nix b/pkgs/tools/system/socklog/default.nix
index dc9486a6e3d5..8ba9ab21b13d 100644
--- a/pkgs/tools/system/socklog/default.nix
+++ b/pkgs/tools/system/socklog/default.nix
@@ -48,7 +48,6 @@ stdenv.mkDerivation rec {
   doCheck = true;
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "System and kernel logging services";
     homepage = "http://smarden.org/socklog/";
     license = licenses.publicDomain;
