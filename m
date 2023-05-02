From: "Levi Gross" <levi@levigross.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] remmina: Use the system's cert store
Date: Tue, 02 May 2023 14:55:58 +0000
Message-ID: <229485.patch.65a512daf3e7@nixpkgs.nixlore.dev>
In-Reply-To: <229485@nixpkgs.nixlore.dev>
References: <229485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229485/commits/65a512daf3e755852a8138fed6ee0fa4a984d19b
X-GitHub-Login: levigross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/remmina/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
index a76bad22c9e2..67882e992cee 100644
--- a/pkgs/applications/networking/remote/remmina/default.nix
+++ b/pkgs/applications/networking/remote/remmina/default.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation rec {
 
   preFixup = ''
     gappsWrapperArgs+=(
+      --set SSL_CERT_DIR : "/etc/ssl/certs/"
       --prefix LD_LIBRARY_PATH : "${libX11.out}/lib"
     )
   '';
