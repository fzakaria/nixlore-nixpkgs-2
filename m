From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] elixir: format: group inherit
Date: Fri, 21 May 2021 08:39:51 +0000
Message-ID: <123876.patch.b3f999a22ec7@nixpkgs.nixlore.dev>
In-Reply-To: <123876@nixpkgs.nixlore.dev>
References: <123876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123876/commits/b3f999a22ec77a8ef051f85db5b0a4f1d5f5724f
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/elixir/generic-builder.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
index 41806d2b752b..3c8b3c9eb656 100644
--- a/pkgs/development/interpreters/elixir/generic-builder.nix
+++ b/pkgs/development/interpreters/elixir/generic-builder.nix
@@ -27,7 +27,7 @@ assert versionAtLeast (getVersion erlang) minimumOTPVersion;
 stdenv.mkDerivation ({
   name = "${baseName}-${version}";
 
-  inherit src version;
+  inherit src version debugInfo;
 
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ erlang ];
@@ -37,8 +37,6 @@ stdenv.mkDerivation ({
 
   setupHook = ./setup-hook.sh;
 
-  inherit debugInfo;
-
   buildFlags = optional debugInfo "ERL_COMPILER_OPTIONS=debug_info";
 
   preBuild = ''
