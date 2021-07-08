From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/39] rebar3-release: add pname
Date: Thu, 08 Jul 2021 17:12:53 +0000
Message-ID: <129672.patch.2e832bb6ef0e@nixpkgs.nixlore.dev>
In-Reply-To: <129672@nixpkgs.nixlore.dev>
References: <129672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129672/commits/2e832bb6ef0e590a207adc1d0af6d3a6a1c725ca
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/rebar3-release.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/beam-modules/rebar3-release.nix b/pkgs/development/beam-modules/rebar3-release.nix
index ba947ae7ec55..4b473b13acae 100644
--- a/pkgs/development/beam-modules/rebar3-release.nix
+++ b/pkgs/development/beam-modules/rebar3-release.nix
@@ -5,7 +5,8 @@
 , lib
 }:
 
-{ name
+{ name ? null
+, pname ? name
 , version
 , src
 , beamDeps ? [ ]
@@ -47,8 +48,8 @@ let
     assert beamDeps != [ ] -> checkouts == null;
     self: stdenv.mkDerivation (attrs // {
 
-      name = "${name}-${version}";
-      inherit version;
+      name = "${pname}-${version}";
+      inherit version pname;
 
       buildInputs = buildInputs ++ [ erlang rebar3 openssl ] ++ beamDeps;
 
