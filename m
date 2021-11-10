From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unbound: don't run tests when cross compiling
Date: Wed, 10 Nov 2021 04:27:19 +0000
Message-ID: <145304.patch.28e5327e96bc@nixpkgs.nixlore.dev>
In-Reply-To: <145304@nixpkgs.nixlore.dev>
References: <145304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145304/commits/28e5327e96bca1f62f9b78963220d5019a74fffe
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/unbound/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
index 26401f229c25..5238f13d6984 100644
--- a/pkgs/tools/networking/unbound/default.nix
+++ b/pkgs/tools/networking/unbound/default.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
 
   checkInputs = [ bison ];
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform == stdenv.hostPlatform;
 
   installFlags = [ "configfile=\${out}/etc/unbound/unbound.conf" ];
 
