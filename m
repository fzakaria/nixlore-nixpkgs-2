From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pure-ftpd: add patch for CVE-2021-40524
Date: Sun, 05 Dec 2021 14:02:42 +0000
Message-ID: <148711.patch.82f811e6ede5@nixpkgs.nixlore.dev>
In-Reply-To: <148711@nixpkgs.nixlore.dev>
References: <148711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148711/commits/82f811e6ede5b137c2102167037308ae903fc0b4
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ftp/pure-ftpd/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/ftp/pure-ftpd/default.nix b/pkgs/servers/ftp/pure-ftpd/default.nix
index b88d926e1db6..abfb1072b03c 100644
--- a/pkgs/servers/ftp/pure-ftpd/default.nix
+++ b/pkgs/servers/ftp/pure-ftpd/default.nix
@@ -20,6 +20,11 @@ stdenv.mkDerivation rec {
       url = "https://github.com/jedisct1/pure-ftpd/commit/bf6fcd4935e95128cf22af5924cdc8fe5c0579da.patch";
       sha256 = "003klx7j82qf92qr1dxg32v5r2bhhywplynd3xil1lbcd3s3mqhi";
     })
+    (fetchpatch {
+      name = "CVE-2021-40524.patch";
+      url = "https://github.com/jedisct1/pure-ftpd/commit/37ad222868e52271905b94afea4fc780d83294b4.patch";
+      sha256 = "0696qilplfd99di0cba1j3r4fg216091c5j7fdn5qk7pk6bw1r69";
+    })
   ];
 
   buildInputs = [ openssl ];
