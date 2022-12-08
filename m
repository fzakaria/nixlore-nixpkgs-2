From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang: don't relink escript on darwin
Date: Thu, 08 Dec 2022 02:02:33 +0000
Message-ID: <205084.patch.f90bf7f13f19@nixpkgs.nixlore.dev>
In-Reply-To: <205084@nixpkgs.nixlore.dev>
References: <205084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205084/commits/f90bf7f13f199fe79a68ec79ecb8a8a3d1d85836
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/generic-builder.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index e716f809de8b..de904ba58d5f 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -137,7 +137,9 @@ stdenv.mkDerivation ({
 
   postInstall = ''
     ln -s $out/lib/erlang/lib/erl_interface*/bin/erl_call $out/bin/erl_call
+  '' + (lib.optionalString stdenv.isLinux ''
     ln -s $out/lib/erlang/bin/escript $out/bin/escript
+  '') + ''
 
     ${postInstall}
   '';
