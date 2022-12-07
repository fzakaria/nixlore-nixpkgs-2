From: "Dany Marcoux" <dmarcoux@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang: Add escript to $PATH
Date: Wed, 07 Dec 2022 08:28:48 +0000
Message-ID: <204954.patch.90496fe2d15d@nixpkgs.nixlore.dev>
In-Reply-To: <204954@nixpkgs.nixlore.dev>
References: <204954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204954/commits/90496fe2d15d457c8a6c7a73e6921f9d83d5cf88
X-GitHub-Login: dmarcoux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #204781
---
 pkgs/development/interpreters/erlang/generic-builder.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index bdfca31d7f7f..e716f809de8b 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -137,6 +137,7 @@ stdenv.mkDerivation ({
 
   postInstall = ''
     ln -s $out/lib/erlang/lib/erl_interface*/bin/erl_call $out/bin/erl_call
+    ln -s $out/lib/erlang/bin/escript $out/bin/escript
 
     ${postInstall}
   '';
