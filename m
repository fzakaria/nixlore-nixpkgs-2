From: "Levi Gross" <levi@levigross.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Use `set-default` so that we don't override the exisiting environment variable
Date: Tue, 02 May 2023 14:56:00 +0000
Message-ID: <229485.patch.fdfe19932f5b@nixpkgs.nixlore.dev>
In-Reply-To: <229485@nixpkgs.nixlore.dev>
References: <229485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229485/commits/fdfe19932f5b92662b9d2c8c6a6902cb06b3debd
X-GitHub-Login: levigross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/remmina/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
index 96585b9fa127..6653e1ac3512 100644
--- a/pkgs/applications/networking/remote/remmina/default.nix
+++ b/pkgs/applications/networking/remote/remmina/default.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
 
   preFixup = ''
     gappsWrapperArgs+=(
-      --set SSL_CERT_DIR "/etc/ssl/certs/"
+      --set-default SSL_CERT_DIR "/etc/ssl/certs/"
       --prefix LD_LIBRARY_PATH : "${libX11.out}/lib"
     )
   '';
