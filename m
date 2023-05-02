From: "Levi Gross" <levigross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Set doesn't take a colon
Date: Tue, 02 May 2023 14:55:59 +0000
Message-ID: <229485.patch.9f805a40876f@nixpkgs.nixlore.dev>
In-Reply-To: <229485@nixpkgs.nixlore.dev>
References: <229485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229485/commits/9f805a40876f52643fd0543fe3bbe5b93b257dba
X-GitHub-Login: levigross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/remmina/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
index 67882e992cee..96585b9fa127 100644
--- a/pkgs/applications/networking/remote/remmina/default.nix
+++ b/pkgs/applications/networking/remote/remmina/default.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
 
   preFixup = ''
     gappsWrapperArgs+=(
-      --set SSL_CERT_DIR : "/etc/ssl/certs/"
+      --set SSL_CERT_DIR "/etc/ssl/certs/"
       --prefix LD_LIBRARY_PATH : "${libX11.out}/lib"
     )
   '';
