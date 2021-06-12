From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-rss-plugin-tumblr-gdpr: 2.1 -> 2.2
Date: Sat, 12 Jun 2021 19:37:29 +0000
Message-ID: <126700.patch.c5811ce005ab@nixpkgs.nixlore.dev>
In-Reply-To: <126700@nixpkgs.nixlore.dev>
References: <126700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126700/commits/c5811ce005abcf2c4cebec0ea43bbd335ae115b0
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes adding a new feed to ttrss.
the release only contains the fix, so it's low risk.
It's not a backport because the plugin has become unnecessary so we are
simply removing it from unstable.
---
 pkgs/servers/tt-rss/plugin-tumblr-gdpr/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/tt-rss/plugin-tumblr-gdpr/default.nix b/pkgs/servers/tt-rss/plugin-tumblr-gdpr/default.nix
index 7df8b7175936..d09598a241fa 100644
--- a/pkgs/servers/tt-rss/plugin-tumblr-gdpr/default.nix
+++ b/pkgs/servers/tt-rss/plugin-tumblr-gdpr/default.nix
@@ -2,19 +2,22 @@
 
 stdenv.mkDerivation rec {
   pname = "tt-rss-plugin-tumblr-gdpr";
-  version = "2.1";
+  version = "2.2";
 
   src = fetchFromGitHub {
     owner = "GregThib";
     repo = "ttrss-tumblr-gdpr";
     rev = "v${version}";
-    sha256 = "09cbghi5b6ww4i5677i39qc9rhpq70xmygp0d7x30239r3i23rpq";
+    sha256 = "sha256-oCdpgfOvXNui2KaS48WeyVy8Of6IlPOxQR6gmPiyH0s=";
   };
 
   installPhase = ''
-    mkdir -p $out/tumblr_gdpr
+    runHook preInstall
 
+    mkdir -p $out/tumblr_gdpr
     cp init.php $out/tumblr_gdpr
+
+    runHook postInstall
   '';
 
   meta = with lib; {
@@ -24,7 +27,7 @@ stdenv.mkDerivation rec {
 
       The name of the plugin in TT-RSS is 'tumblr_gdpr'.
     '';
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
     homepage = "https://github.com/GregThib/ttrss-tumblr-gdpr";
     maintainers = with maintainers; [ das_j ];
     platforms = platforms.all;
