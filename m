From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mc: fix lib.optional being passed a list
Date: Tue, 14 Feb 2023 22:28:47 +0000
Message-ID: <216384.patch.422e537bee72@nixpkgs.nixlore.dev>
In-Reply-To: <216384@nixpkgs.nixlore.dev>
References: <216384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216384/commits/422e537bee729d6985c3b135f79212608e923cc5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/file-managers/mc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/file-managers/mc/default.nix b/pkgs/applications/file-managers/mc/default.nix
index d45e6a699aeb..a61b0980d851 100644
--- a/pkgs/applications/file-managers/mc/default.nix
+++ b/pkgs/applications/file-managers/mc/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     openssl
     slang
     zip
-  ] ++ lib.optional x11Support [ libX11 ]
+  ] ++ lib.optionals x11Support [ libX11 ]
     ++ lib.optionals (!stdenv.isDarwin) [ e2fsprogs gpm ];
 
   enableParallelBuilding = true;
