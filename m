From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetch-hex: deprecate phases fix
Date: Tue, 17 Aug 2021 03:07:46 +0000
Message-ID: <134386.patch.6112b733e6d1@nixpkgs.nixlore.dev>
In-Reply-To: <134386@nixpkgs.nixlore.dev>
References: <134386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134386/commits/6112b733e6d1b2c207406b45d33057992e05d384
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/fetch-hex.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/beam-modules/fetch-hex.nix b/pkgs/development/beam-modules/fetch-hex.nix
index 35e5036076ff..9c2ed1ea22b6 100644
--- a/pkgs/development/beam-modules/fetch-hex.nix
+++ b/pkgs/development/beam-modules/fetch-hex.nix
@@ -11,6 +11,9 @@ with lib;
 stdenv.mkDerivation ({
   pname = "hex-source-${pkg}";
   inherit version;
+  dontBuild = true;
+  dontConfigure = true;
+  dontFixup = true;
 
   src = fetchurl {
     url = "https://repo.hex.pm/tarballs/${pkg}-${version}.tar";
