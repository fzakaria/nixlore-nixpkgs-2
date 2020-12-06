From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] top-level/static.nix: also enable static for nixUnstable
Date: Sun, 06 Dec 2020 23:11:56 +0000
Message-ID: <106115.patch.399ac47521d8@nixpkgs.nixlore.dev>
In-Reply-To: <106115@nixpkgs.nixlore.dev>
References: <106115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106115/commits/399ac47521d80182668ecbb2360b13ff41e119de
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index caea8040620f..82708d112f1e 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -163,6 +163,7 @@ in {
   };
   mkl = super.mkl.override { enableStatic = true; };
   nix = super.nix.override { enableStatic = true; };
+  nixUnstable = super.nixUnstable.override { enableStatic = true; };
   openssl = (super.openssl_1_1.override { static = true; }).overrideAttrs (o: {
     # OpenSSL doesn't like the `--enable-static` / `--disable-shared` flags.
     configureFlags = (removeUnknownConfigureFlags o.configureFlags);
