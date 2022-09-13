From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genact: 1.0.2 -> 1.1.1
Date: Tue, 13 Sep 2022 15:05:03 +0000
Message-ID: <191077.patch.174e579bd529@nixpkgs.nixlore.dev>
In-Reply-To: <191077@nixpkgs.nixlore.dev>
References: <191077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191077/commits/174e579bd529667fddb76b00594d77f4ea614bc7
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/genact/default.nix | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/genact/default.nix b/pkgs/applications/misc/genact/default.nix
index 97abbaca77a0..c5d48ff454e4 100644
--- a/pkgs/applications/misc/genact/default.nix
+++ b/pkgs/applications/misc/genact/default.nix
@@ -1,17 +1,32 @@
-{ lib, rustPlatform, fetchFromGitHub }:
+{ lib, rustPlatform, fetchFromGitHub, jq }:
 
 rustPlatform.buildRustPackage rec {
   pname = "genact";
-  version = "1.0.2";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "svenstaro";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-lZNVXBIYl9niqdwNcSzQwQTdxlA4kKQ/WrEt93cQDJU=";
+    sha256 = "sha256-Mw6mPOxiWnYu2QgqL4VccwwJhdxZ7zLJyX/oJWfGUhw=";
   };
 
-  cargoSha256 = "sha256-9IiA7KAaj9bLJ7QSB/ojLEiUVv0FGYsu9by4NSfMtiE=";
+  cargoSha256 = "sha256-ygQklcRjdffGl0s77MwKsyHVJWqWJZHq4SU38cSMVug=";
+
+  depsExtraArgs = {
+    nativeBuildInputs = [ jq ];
+    postBuild = ''
+      pushd $name/humansize
+
+      [ -d feature-tests ] && rm -r feature-tests
+
+      jq '.files |= with_entries(select(.key | startswith("feature-tests") | not))' \
+        -c .cargo-checksum.json > .cargo-checksum.json.new
+      mv .cargo-checksum.json{.new,}
+
+      popd
+    '';
+  };
 
   meta = with lib; {
     description = "A nonsense activity generator";
