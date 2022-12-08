From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang: fix build
Date: Thu, 08 Dec 2022 12:46:04 +0000
Message-ID: <205129.patch.bf4694455b4e@nixpkgs.nixlore.dev>
In-Reply-To: <205129@nixpkgs.nixlore.dev>
References: <205129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205129/commits/bf4694455b4e0eed45598891fca20741293e1047
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/generic-builder.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index de904ba58d5f..bdfca31d7f7f 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -137,9 +137,6 @@ stdenv.mkDerivation ({
 
   postInstall = ''
     ln -s $out/lib/erlang/lib/erl_interface*/bin/erl_call $out/bin/erl_call
-  '' + (lib.optionalString stdenv.isLinux ''
-    ln -s $out/lib/erlang/bin/escript $out/bin/escript
-  '') + ''
 
     ${postInstall}
   '';
