From: "Thomas Nixon" <tom@tomn.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetch-rebar-deps: fix bad use of prePhases
Date: Sun, 16 Jan 2022 01:03:08 +0000
Message-ID: <155166.patch.5c5a6050822c@nixpkgs.nixlore.dev>
In-Reply-To: <155166@nixpkgs.nixlore.dev>
References: <155166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155166/commits/5c5a6050822c6a2c1b7fda23fa6ea10200c9e5b9
X-GitHub-Login: tomjnixon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was introduced in 50dd4a6cb2c8003d995459db7c9e8d8eee59cc08

'prePhases' is a list of phase names, so this failed trying to run 'cp'
with no arguments.
---
 pkgs/development/beam-modules/fetch-rebar-deps.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/fetch-rebar-deps.nix b/pkgs/development/beam-modules/fetch-rebar-deps.nix
index 31bef024d320..68565dd04543 100644
--- a/pkgs/development/beam-modules/fetch-rebar-deps.nix
+++ b/pkgs/development/beam-modules/fetch-rebar-deps.nix
@@ -17,8 +17,9 @@ stdenv.mkDerivation ({
   dontConfigure = true;
   dontBuild = true;
   dontFixup = true;
+  prePhases = [ "downloadPhase" ];
 
-  prePhases = ''
+  downloadPhase = ''
     cp ${src} .
     HOME='.' DEBUG=1 ${rebar3}/bin/rebar3 get-deps
   '';
