From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/41] better handling of $MACHINE
Date: Mon, 20 Jun 2022 12:26:02 +0000
Message-ID: <178320.patch.320401999b24@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/320401999b2407b54d3919a71dfa1b72a93cf893
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index bae7b8d2e58d..3df0f8f1c095 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -46,6 +46,10 @@ let
   luaPackages_lpeg_src_rock    = makeSourceRock "lpeg";
   luaPackages_luajson_src_rock = makeSourceRock "luajson";
 
+  # this needs to exactly match `${stdenv.cc}/bin/cc -dumpmachine`,
+  # which it should... we hope.
+  MACHINE = stdenv.buildPlatform.config;
+
   # read the vendored.nix file and add additional attrs which can be
   # computed from those which are hand-maintained (see vendored.nix)
   vendored = lib.mapAttrs (name: attrs:
