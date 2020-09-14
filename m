From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sozu: 0.11.46 -> 0.11.50; fix Darwin build
Date: Mon, 14 Sep 2020 04:53:05 +0000
Message-ID: <97949.patch.7cc977e1823b@nixpkgs.nixlore.dev>
In-Reply-To: <97949@nixpkgs.nixlore.dev>
References: <97949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97949/commits/7cc977e1823b58283bcf0980ca4a46eb5d4e453b
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sozu/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/sozu/default.nix b/pkgs/servers/sozu/default.nix
index 1e8083587055..c6b3ca7f6210 100644
--- a/pkgs/servers/sozu/default.nix
+++ b/pkgs/servers/sozu/default.nix
@@ -1,17 +1,19 @@
-{ stdenv, rustPlatform, fetchFromGitHub }:
+{ stdenv, rustPlatform, fetchFromGitHub, Security }:
 
 rustPlatform.buildRustPackage rec {
     pname = "sozu";
-    version = "0.11.46";
+    version = "0.11.50";
 
     src = fetchFromGitHub {
         owner = "sozu-proxy";
         repo = pname;
         rev = version;
-        sha256 = "0anng5qvdx9plxs9qqr5wmjjz0gx5113jq28xwbxaaklvd4ni7cm";
+        sha256 = "1srg2b8vwc4vp07kg4fizqj1rbm9hvf6hj1mjdh6yvb9cpbw3jz7";
     };
 
-    cargoSha256 = "19c2s9h4jk9pff72wdqw384mvrf40d8x4sx7qysnpb4hayq2ijh3";
+    cargoSha256 = "5WOigCiQZQ5DaTd15vV8pUh8Xl3UIe9yLG1ptUtY+iA=";
+
+    buildInputs = stdenv.lib.optionals stdenv.isDarwin [ Security ];
 
     meta = with stdenv.lib; {
         description = "Open Source HTTP Reverse Proxy built in Rust for Immutable Infrastructures";
