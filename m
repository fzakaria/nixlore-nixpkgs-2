From: "Tethys Svensson" <freaken@freaken.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: Unblock nixos-unstable by using the correct argument to fetchurl
Date: Sun, 06 Sep 2020 13:22:21 +0000
Message-ID: <97287.patch.2927a19be31e@nixpkgs.nixlore.dev>
In-Reply-To: <97287@nixpkgs.nixlore.dev>
References: <97287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97287/commits/2927a19be31e6c4311b77991d6641328dc560256
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 1b3f284e1b3d..b04c3cce7764 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -67,7 +67,7 @@ let
   pkgSuffix = if channel == "dev" then "unstable" else channel;
   pkgName = "google-chrome-${pkgSuffix}";
   chromeSrc = fetchurl {
-    url = map (repo: "${repo}/${pkgName}/${pkgName}_${version}-1_amd64.deb") [
+    urls = map (repo: "${repo}/${pkgName}/${pkgName}_${version}-1_amd64.deb") [
       "https://dl.google.com/linux/chrome/deb/pool/main/g"
       "http://95.31.35.30/chrome/pool/main/g"
       "http://mirror.pcbeta.com/google/chrome/deb/pool/main/g"
