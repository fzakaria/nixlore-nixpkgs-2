From: "Michael Reilly" <OmnipotentEntity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgloader: Use OpenSSL 1.0.2 (incompatible with OpenSSL 1.1)
Date: Fri, 05 Jun 2020 10:58:00 +0000
Message-ID: <89533.patch.8cf4cabe2dac@nixpkgs.nixlore.dev>
In-Reply-To: <89533@nixpkgs.nixlore.dev>
References: <89533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89533/commits/8cf4cabe2dac8869a845f351cacc704c716414df
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/dimitri/pgloader/issues/1081 and https://github.com/dimitri/pgloader/issues/794
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba0bf29fa7b5..edb041154209 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4044,7 +4044,9 @@ in
 
   pgformatter = callPackage ../development/tools/pgformatter { };
 
-  pgloader = callPackage ../development/tools/pgloader { };
+  pgloader = callPackage ../development/tools/pgloader {
+    openssl = openssl_1_0_2;
+  };
 
   pigz = callPackage ../tools/compression/pigz { };
 
