From: "nek0" <nek0@nek0.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] expand directory creation
Date: Fri, 25 Dec 2020 16:47:08 +0000
Message-ID: <107584.patch.70367f5bc9f1@nixpkgs.nixlore.dev>
In-Reply-To: <107584@nixpkgs.nixlore.dev>
References: <107584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107584/commits/70367f5bc9f1f594adf9b979c3808946385d1ca6
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/epkowa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/epkowa/default.nix b/pkgs/misc/drivers/epkowa/default.nix
index e4502fc43bdb..9054c4c48f8a 100644
--- a/pkgs/misc/drivers/epkowa/default.nix
+++ b/pkgs/misc/drivers/epkowa/default.nix
@@ -84,7 +84,7 @@ let plugins = {
       ${rpm}/bin/rpm2cpio iscan-plugin-perfection-v370-*.x86_64.rpm | ${cpio}/bin/cpio -idmv
 
 
-      mkdir $out{,/share,/lib}
+      mkdir -p $out/share $out/lib
       cp -r usr/share/{iscan-data,iscan}/ $out/share
       cp -r usr/lib64/iscan $out/lib
       mv $out/share/iscan $out/share/esci
