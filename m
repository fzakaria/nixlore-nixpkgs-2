From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] jigdo: mark broken for x86_64
Date: Mon, 30 May 2022 20:41:20 +0000
Message-ID: <175520.patch.971e07c03bb8@nixpkgs.nixlore.dev>
In-Reply-To: <175520@nixpkgs.nixlore.dev>
References: <175520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175520/commits/971e07c03bb879bea48740935c09f84cc37c88a4
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/jigdo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/jigdo/default.nix b/pkgs/applications/misc/jigdo/default.nix
index 9e07193cdb7f..3647830e9331 100644
--- a/pkgs/applications/misc/jigdo/default.nix
+++ b/pkgs/applications/misc/jigdo/default.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation rec {
   configureFlags = [ "--without-libdb" ];
 
   meta = with lib; {
+    broken = stdenv.isx86_64;
     description = "Download utility that can fetch files from several sources simultaneously";
     homepage = "http://atterer.org/jigdo/";
     license = licenses.gpl2Only;
