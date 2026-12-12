From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] geoipjava: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:24:21 +0000
Message-ID: <601527.patch.a99d0320b1aa@nixpkgs.nixlore.dev>
In-Reply-To: <601527@nixpkgs.nixlore.dev>
References: <601527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601527/commits/a99d0320b1aaa3563f7b045903bc4df767231f89
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geoipjava/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/geoipjava/package.nix b/pkgs/by-name/ge/geoipjava/package.nix
index be68dbea92fb..da2f526c74ab 100644
--- a/pkgs/by-name/ge/geoipjava/package.nix
+++ b/pkgs/by-name/ge/geoipjava/package.nix
@@ -14,8 +14,13 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://geolite.maxmind.com/download/geoip/api/java/GeoIPJava-${finalAttrs.version}.zip";
     sha256 = "1gb2d0qvvq7xankz7l7ymbr3qprwk9bifpy4hlgw0sq4i6a55ypd";
   };
-  nativeBuildInputs = [ unzip ];
-  buildInputs = [ jdk ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    jdk
+    unzip
+  ];
   buildPhase = ''
     cd source
     javac $(find . -name \*.java)
