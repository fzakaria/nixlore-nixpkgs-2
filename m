From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] root: disable root7 on darwin
Date: Thu, 27 Apr 2023 22:45:10 +0000
Message-ID: <228616.patch.ad55c5e22156@nixpkgs.nixlore.dev>
In-Reply-To: <228616@nixpkgs.nixlore.dev>
References: <228616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228616/commits/ad55c5e221560a5b4676f7cbbb0cbd3da35c1ba4
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/root/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index c98c50273f47..3a51fc4252fd 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -191,7 +191,7 @@ stdenv.mkDerivation rec {
     "-Dpythia6=OFF"
     "-Dpythia8=OFF"
     "-Drfio=OFF"
-    "-Droot7=ON"
+    "-Droot7=${if stdenv.isDarwin then "OFF" else "ON"}"
     "-Dsqlite=OFF"
     "-Dssl=ON"
     "-Dtmva=ON"
