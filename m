From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] vieb: use electron.exec to run electron
Date: Wed, 03 Aug 2022 20:24:20 +0000
Message-ID: <185050.patch.e4bd37d72ff5@nixpkgs.nixlore.dev>
In-Reply-To: <185050@nixpkgs.nixlore.dev>
References: <185050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185050/commits/e4bd37d72ff58995e874cc6e7f06738565f9e994
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/vieb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/vieb/default.nix b/pkgs/applications/networking/browsers/vieb/default.nix
index 29f3cbd0b13b..402d67290f6e 100644
--- a/pkgs/applications/networking/browsers/vieb/default.nix
+++ b/pkgs/applications/networking/browsers/vieb/default.nix
@@ -47,7 +47,7 @@ mkYarnPackage rec {
     done
     popd
 
-    makeWrapper ${electron}/bin/electron $out/bin/vieb \
+    makeWrapper ${electron.exec} $out/bin/vieb \
       --add-flags $out/libexec/vieb/node_modules/vieb/app
   '';
 
