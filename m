From: "mib" <mib@mib.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pynitrokey: add missing python dependency
Date: Wed, 13 Sep 2023 07:56:36 +0000
Message-ID: <254903.patch.c91f8c3831da@nixpkgs.nixlore.dev>
In-Reply-To: <254903@nixpkgs.nixlore.dev>
References: <254903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254903/commits/c91f8c3831da8a6bc3bd6b4a4b184f64d0312640
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails at runtime without the importlib-metadata dependency
---
 pkgs/tools/security/pynitrokey/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/pynitrokey/default.nix b/pkgs/tools/security/pynitrokey/default.nix
index 337d08da9624..b9847171616f 100644
--- a/pkgs/tools/security/pynitrokey/default.nix
+++ b/pkgs/tools/security/pynitrokey/default.nix
@@ -39,6 +39,7 @@ buildPythonApplication rec {
     urllib3
     tlv8
     typing-extensions
+    importlib-metadata
   ];
 
   nativeBuildInputs = [
