From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] fetchfirefoxaddon: make reproducible
Date: Sat, 10 Jun 2023 05:29:43 +0000
Message-ID: <236976.patch.2e02abd798f7@nixpkgs.nixlore.dev>
In-Reply-To: <236976@nixpkgs.nixlore.dev>
References: <236976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236976/commits/2e02abd798f741887ab4e5983c29e1c22f754c9b
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchfirefoxaddon/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/fetchfirefoxaddon/default.nix b/pkgs/build-support/fetchfirefoxaddon/default.nix
index 3ef344a209a4..41eaa550ea27 100644
--- a/pkgs/build-support/fetchfirefoxaddon/default.nix
+++ b/pkgs/build-support/fetchfirefoxaddon/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , fetchurl
 , jq
+, strip-nondeterminism
 , unzip
 , writeScript
 , zip
@@ -44,11 +45,13 @@ stdenv.mkDerivation {
     echo "$NEW_MANIFEST" > "$out/$UUID/manifest.json"
     cd "$out/$UUID"
     zip -r -q -FS "$out/$UUID.xpi" *
+    strip-nondeterminism "$out/$UUID.xpi"
     rm -r "$out/$UUID"
   '';
 
   nativeBuildInputs = [
     jq
+    strip-nondeterminism
     unzip
     zip
   ];
