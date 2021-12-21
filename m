From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pure-ftpd: add patch for CVE-2021-40524
Date: Tue, 21 Dec 2021 18:27:43 +0000
Message-ID: <151611.patch.6ec0b338d70d@nixpkgs.nixlore.dev>
In-Reply-To: <151611@nixpkgs.nixlore.dev>
References: <151611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151611/commits/6ec0b338d70d18a0161a2075235e5628c999b5d2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 82f811e6ede5b137c2102167037308ae903fc0b4)
---
 pkgs/servers/ftp/pure-ftpd/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/ftp/pure-ftpd/default.nix b/pkgs/servers/ftp/pure-ftpd/default.nix
index 3ea030440626..21897d859847 100644
--- a/pkgs/servers/ftp/pure-ftpd/default.nix
+++ b/pkgs/servers/ftp/pure-ftpd/default.nix
@@ -19,6 +19,11 @@ stdenv.mkDerivation rec {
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
