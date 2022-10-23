From: "deltadelta" <contact@libellules.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lldap: add front-end
Date: Sun, 23 Oct 2022 12:05:53 +0000
Message-ID: <197362.patch.69e9451fe783@nixpkgs.nixlore.dev>
In-Reply-To: <197362@nixpkgs.nixlore.dev>
References: <197362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197362/commits/69e9451fe7838b6fbf08277dda6d9465332185e3
X-GitHub-Login: tournemire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ldap/lldap/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
index a473f6d3b9d8..246af0fa9ba5 100644
--- a/pkgs/servers/ldap/lldap/default.nix
+++ b/pkgs/servers/ldap/lldap/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, rustPlatform }:
+{ lib, fetchFromGitHub, rustPlatform, pkg-config, openssl, which, wasm-pack, nodePackages, rustup }:
 
 rustPlatform.buildRustPackage rec {
   pname = "lldap";
@@ -16,6 +16,13 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-pO0kEVzgfOGn4PBzTrUyVfcelS+W6RfkYURTUXpms2k=";
 
+  nativeBuildInputs = [ pkg-config which wasm-pack nodePackages.rollup ];
+  buildInputs = [ openssl ];
+
+  postBuild = ''
+    ./app/build.sh
+  '';
+
   meta = with lib; {
     description = "Light LDAP implementation";
     longDescription = ''
