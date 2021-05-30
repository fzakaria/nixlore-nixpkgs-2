From: =?utf-8?q?Hl=C3=B6=C3=B0ver_Sigur=C3=B0sson?= <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Update pkgs/tools/typesetting/lowdown/default.nix
Date: Sun, 30 May 2021 23:15:00 +0000
Message-ID: <125004.patch.33e9bc9b4388@nixpkgs.nixlore.dev>
In-Reply-To: <125004@nixpkgs.nixlore.dev>
References: <125004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125004/commits/33e9bc9b4388f7733442daccca8ae94e5f1db573
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/tools/typesetting/lowdown/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
index 257f02e0dd3a..174052b9aecb 100644
--- a/pkgs/tools/typesetting/lowdown/default.nix
+++ b/pkgs/tools/typesetting/lowdown/default.nix
@@ -14,7 +14,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ which ]
     ++ lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ];
 
-  preConfigure = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64)
+  preConfigure = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
+    echo 'HAVE_SANDBOX_INIT=0' > configure.local
+  ''
     "echo 'HAVE_SANDBOX_INIT=0' > configure.local";
 
   configurePhase = ''
