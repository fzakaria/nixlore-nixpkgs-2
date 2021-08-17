From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetch-rebar-deps: phases deprecation fix
Date: Tue, 17 Aug 2021 03:07:47 +0000
Message-ID: <134386.patch.7fdd117d66c4@nixpkgs.nixlore.dev>
In-Reply-To: <134386@nixpkgs.nixlore.dev>
References: <134386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134386/commits/7fdd117d66c48c40717caeb068babf2f07961724
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/fetch-rebar-deps.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/beam-modules/fetch-rebar-deps.nix b/pkgs/development/beam-modules/fetch-rebar-deps.nix
index 0cf2c4c6cb0b..31bef024d320 100644
--- a/pkgs/development/beam-modules/fetch-rebar-deps.nix
+++ b/pkgs/development/beam-modules/fetch-rebar-deps.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation ({
   inherit version;
 
   dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
 
   prePhases = ''
     cp ${src} .
