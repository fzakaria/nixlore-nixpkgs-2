From: "Alvar Penning" <post@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spdx-license-list-data: include other formats
Date: Fri, 11 Feb 2022 09:09:47 +0000
Message-ID: <159182.patch.a25445147ecf@nixpkgs.nixlore.dev>
In-Reply-To: <159182@nixpkgs.nixlore.dev>
References: <159182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159182/commits/a25445147ecfd47ae0ed010a391faf84b8123ae4
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/spdx-license-list-data/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/misc/spdx-license-list-data/default.nix b/pkgs/data/misc/spdx-license-list-data/default.nix
index 23d5be672c19..088b5394c39e 100644
--- a/pkgs/data/misc/spdx-license-list-data/default.nix
+++ b/pkgs/data/misc/spdx-license-list-data/default.nix
@@ -11,10 +11,14 @@ stdenvNoCC.mkDerivation rec {
     sha256 = "1h6dj9lyfhk43b7f7ryxfzdf6v1bjq1zq6fmsqdkvdqpih87vwql";
   };
 
+  # List of file formats to package.
+  _types = "html json jsonld rdfa rdfnt rdfturtle rdfxml template text";
+
   installPhase = ''
     runHook preInstall
 
-    install -vDt $out/json json/licenses.json
+    mkdir -p $out
+    cp -ar $_types $out
 
     runHook postInstall
   '';
