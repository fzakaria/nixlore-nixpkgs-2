From: "Tethys Svensson" <freaken@freaken.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] chromium: Unblock nixos-unstable by using the correct argument to fetchurl
Date: Mon, 09 Nov 2020 20:19:59 +0000
Message-ID: <103231.patch.79b88efc582a@nixpkgs.nixlore.dev>
In-Reply-To: <103231@nixpkgs.nixlore.dev>
References: <103231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103231/commits/79b88efc582a784dd2189744925c45d0321cb0c4
X-GitHub-Login: shdpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2927a19be31e6c4311b77991d6641328dc560256)
---
 pkgs/applications/networking/browsers/chromium/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index dd570986a45c..daf45c7e0b07 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -65,7 +65,7 @@ let
   pkgSuffix = if channel == "dev" then "unstable" else channel;
   pkgName = "google-chrome-${pkgSuffix}";
   chromeSrc = fetchurl {
-    url = map (repo: "${repo}/${pkgName}/${pkgName}_${version}-1_amd64.deb") [
+    urls = map (repo: "${repo}/${pkgName}/${pkgName}_${version}-1_amd64.deb") [
       "https://dl.google.com/linux/chrome/deb/pool/main/g"
       "http://95.31.35.30/chrome/pool/main/g"
       "http://mirror.pcbeta.com/google/chrome/deb/pool/main/g"
