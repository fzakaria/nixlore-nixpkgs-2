From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba: explicitly enable libunwind
Date: Sat, 19 Nov 2022 10:22:22 +0000
Message-ID: <201875.patch.3258ea19c3c4@nixpkgs.nixlore.dev>
In-Reply-To: <201875@nixpkgs.nixlore.dev>
References: <201875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201875/commits/3258ea19c3c40f00ffd60dcb1030940cf096a446
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes build of pkgsMusl.samba
---
 pkgs/servers/samba/4.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 4a76fd22c93c..f5276e104faa 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -131,6 +131,7 @@ stdenv.mkDerivation rec {
   wafConfigureFlags = [
     "--with-static-modules=NONE"
     "--with-shared-modules=ALL"
+    "--with-libunwind"
     "--enable-fhs"
     "--sysconfdir=/etc"
     "--localstatedir=/var"
