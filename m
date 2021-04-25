From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic: don't overwrite openssl version
Date: Sun, 25 Apr 2021 15:22:11 +0000
Message-ID: <120608.patch.1d715c0614d4@nixpkgs.nixlore.dev>
In-Reply-To: <120608@nixpkgs.nixlore.dev>
References: <120608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120608/commits/1d715c0614d4ccb39b1307ed61d53004dc446373
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 3cddcde603d8..eec444473eca 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -110,8 +110,11 @@ in {
     if set ? overrideScope' then set.overrideScope' ocamlStaticAdapter else set
   ) super.ocaml-ng;
 
-  openssl = super.openssl_1_1.overrideAttrs (o: {
-    # OpenSSL doesn't like the `--enable-static` / `--disable-shared` flags.
+  # OpenSSL doesn't like the `--enable-static` / `--disable-shared` flags.
+  openssl_1_0_2 = super.openssl_1_0_2.overrideAttrs (o: {
+    configureFlags = (removeUnknownConfigureFlags o.configureFlags);
+  });
+  openssl_1_1 = super.openssl_1_1.overrideAttrs (o: {
     configureFlags = (removeUnknownConfigureFlags o.configureFlags);
   });
 
