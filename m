From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cc65: enable parallel building
Date: Mon, 07 Jun 2021 14:13:54 +0000
Message-ID: <126071.patch.22ab1a4a00fc@nixpkgs.nixlore.dev>
In-Reply-To: <126071@nixpkgs.nixlore.dev>
References: <126071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126071/commits/22ab1a4a00fca0d54e6f0ed4eb26a3dd8e873a13
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cc65/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/cc65/default.nix b/pkgs/development/compilers/cc65/default.nix
index 502cecfa8cfb..cb2410ba06a4 100644
--- a/pkgs/development/compilers/cc65/default.nix
+++ b/pkgs/development/compilers/cc65/default.nix
@@ -13,6 +13,8 @@ gccStdenv.mkDerivation rec {
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
+  enableParallelBuilding = true;
+
   meta = with lib; {
     homepage = "https://cc65.github.io/";
     description = "C compiler for processors of 6502 family";
