From: "Rasmus Rendal" <rasmus@rend.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnum4: Disable stack protector when using MinGW
Date: Fri, 06 May 2022 15:30:26 +0000
Message-ID: <171828.patch.d0bed3b7dd35@nixpkgs.nixlore.dev>
In-Reply-To: <171828@nixpkgs.nixlore.dev>
References: <171828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171828/commits/d0bed3b7dd35cf0f4087da5e14ada333ed49ab33
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would not build otherwise.
---
 pkgs/development/tools/misc/gnum4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/gnum4/default.nix b/pkgs/development/tools/misc/gnum4/default.nix
index e0f71b2b3c31..f7934ff62b9c 100644
--- a/pkgs/development/tools/misc/gnum4/default.nix
+++ b/pkgs/development/tools/misc/gnum4/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   doCheck = false;
 
-  configureFlags = [ "--with-syscmd-shell=${stdenv.shell}" ];
+  configureFlags = [ "--with-syscmd-shell=${stdenv.shell}" ] ++ lib.optional stdenv.hostPlatform.isMinGW [ "CFLAGS=-fno-stack-protector" ];
 
   meta = {
     description = "GNU M4, a macro processor";
