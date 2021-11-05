From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fetchurl: define zlib for perl bootstrapping
Date: Fri, 05 Nov 2021 13:42:46 +0000
Message-ID: <144747.patch.e79cb4192301@nixpkgs.nixlore.dev>
In-Reply-To: <144747@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747/commits/e79cb41923019b7da58c57650a2159137ad8542b
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 485c5fc39784..94d41dd1d746 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -838,7 +838,7 @@ with pkgs;
             fetchurl = stdenv.fetchurlBoot;
           };
         });
-        perl = buildPackages.perl.override { fetchurl = stdenv.fetchurlBoot; };
+        perl = buildPackages.perl.override { fetchurl = stdenv.fetchurlBoot; inherit zlib; };
         openssl = buildPackages.openssl.override {
           fetchurl = stdenv.fetchurlBoot;
           buildPackages = {
