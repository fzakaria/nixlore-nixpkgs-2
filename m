From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dash: enable parallel building
Date: Sun, 04 Apr 2021 18:56:19 +0000
Message-ID: <118491.patch.91f4afd66a25@nixpkgs.nixlore.dev>
In-Reply-To: <118491@nixpkgs.nixlore.dev>
References: <118491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118491/commits/91f4afd66a25c15c28175a112dac8eeac6df16b1
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/dash/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/shells/dash/default.nix b/pkgs/shells/dash/default.nix
index fedd22c0b4ec..f044c41b73d6 100644
--- a/pkgs/shells/dash/default.nix
+++ b/pkgs/shells/dash/default.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--with-libedit" ];
 
+  enableParallelBuilding = true;
+
   meta = with lib; {
     homepage = "http://gondor.apana.org.au/~herbert/dash/";
     description = "A POSIX-compliant implementation of /bin/sh that aims to be as small as possible";
