From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse: 21.3.11.5 -> 21.8.8.29
Date: Fri, 08 Oct 2021 13:48:35 +0000
Message-ID: <140980.patch.62dc8ef7790b@nixpkgs.nixlore.dev>
In-Reply-To: <140980@nixpkgs.nixlore.dev>
References: <140980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140980/commits/62dc8ef7790b8a4707f2887246a57b9a8347ed6b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new release contains a fix for MariaDB[1] that unbreaks the package.

[1] https://github.com/ClickHouse/ClickHouse/commit/a7e761d04f85446e086152b83332ea034cdf0479
---
 pkgs/servers/clickhouse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
index 8c71b37d526b..ce514ea31c03 100644
--- a/pkgs/servers/clickhouse/default.nix
+++ b/pkgs/servers/clickhouse/default.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation rec {
   pname = "clickhouse";
-  version = "21.3.11.5";
+  version = "21.8.8.29";
 
   broken = stdenv.buildPlatform.is32bit; # not supposed to work on 32-bit https://github.com/ClickHouse/ClickHouse/pull/23959#issuecomment-835343685
 
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     repo   = "ClickHouse";
     rev    = "v${version}-lts";
     fetchSubmodules = true;
-    sha256 = "sha256-V62Z82p21qtvSOsoXM225/Wkc9F+dvVMz0xpVjhgZVo=";
+    sha256 = "1hvsnh3fzbh1vl7cki0sbpd5ar6cxdc7k3mfqby0xxv3zfywmmr2";
   };
 
   nativeBuildInputs = [ cmake libtool llvm-bintools ninja ];
