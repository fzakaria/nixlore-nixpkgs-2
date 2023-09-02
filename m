From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mona-sans: 1.0 -> 1.0.1
Date: Sat, 02 Sep 2023 15:03:06 +0000
Message-ID: <252958.patch.6702a5913060@nixpkgs.nixlore.dev>
In-Reply-To: <252958@nixpkgs.nixlore.dev>
References: <252958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252958/commits/6702a5913060afc4bb3a966d43e8159b3f7c440e
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/github/mona-sans/compare/v1.0...v1.0.1

Changelog: https://github.com/github/mona-sans/releases/tag/v1.0.1
---
 pkgs/data/fonts/mona-sans/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/data/fonts/mona-sans/default.nix b/pkgs/data/fonts/mona-sans/default.nix
index b43a01b4fecfb..d68e0b65c2224 100644
--- a/pkgs/data/fonts/mona-sans/default.nix
+++ b/pkgs/data/fonts/mona-sans/default.nix
@@ -5,22 +5,24 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mona-sans";
-  version = "1.0";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
-    rev = "v" + version;
+    rev = "v${version}";
     owner = "github";
-    repo = pname;
-    sha256 = "iJhbSGNByOvtJd9hEh0g7Ht6eoAJ18jco0oHGqjOiLQ=";
+    repo = "mona-sans";
+    sha256 = "sha256-XvqLFzlgIqx9aZH2SEAtwMiuWgUiDi/gHGSpfreUHuk=";
   };
 
   installPhase = ''
-    install -m644 --target $out/share/fonts/truetype/mona-sans -D $src/dist/*.ttf
+    install -D -m444 -t $out/share/fonts/opentype fonts/otf/*.otf
+    install -D -m444 -t $out/share/fonts/truetype fonts/ttf/*.ttf fonts/variable/*.ttf
   '';
 
   meta = {
     description = "A variable font from GitHub";
     homepage = "https://github.com/github/mona-sans";
+    changelog = "https://github.com/github/mona-sans/releases/tag/v${version}";
     license = lib.licenses.ofl;
     longDescription = ''
       A strong and versatile typeface, designed together with Degarism and
