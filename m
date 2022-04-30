From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] php.mkExtension: Run installPhase pre/post hooks
Date: Sat, 30 Apr 2022 00:35:29 +0000
Message-ID: <170962.patch.b2ae4d5a0ed0@nixpkgs.nixlore.dev>
In-Reply-To: <170962@nixpkgs.nixlore.dev>
References: <170962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170962/commits/b2ae4d5a0ed0578f3bed6424c0ba51fc9dd61a18
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index de750079a00c..2210a080a72a 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -129,6 +129,8 @@ lib.makeScope pkgs.newScope (self: with self; {
       '';
 
       installPhase = ''
+        runHook preInstall
+
         mkdir -p $out/lib/php/extensions
         cp modules/${name}.so $out/lib/php/extensions/${name}.so
         mkdir -p $dev/include
@@ -137,6 +139,8 @@ lib.makeScope pkgs.newScope (self: with self; {
                               --filter="- *" \
                               --prune-empty-dirs \
                               . $dev/include/
+
+        runHook postInstall
       '';
 
       meta = {
