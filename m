From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] qemu: remove not require enableParallelBuild
Date: Tue, 27 Apr 2021 21:00:38 +0000
Message-ID: <120935.patch.52a2d75aa7ca@nixpkgs.nixlore.dev>
In-Reply-To: <120935@nixpkgs.nixlore.dev>
References: <120935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120935/commits/52a2d75aa7ca7850cd8331d0429e0ec3e59d7169
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 993fb95e7832e62e8de93735ffcd2006bc693fc5)
---
 pkgs/applications/virtualization/qemu/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index df1d51d1cc48..897e521c2837 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -72,7 +72,6 @@ stdenv.mkDerivation rec {
     ++ optionals virglSupport [ virglrenderer ]
     ++ optionals smbdSupport [ samba ];
 
-  enableParallelBuilding = true;
   dontUseMesonConfigure = true; # meson's configurePhase isn't compatible with qemu build
 
   outputs = [ "out" "ga" ];
