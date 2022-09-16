From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/38] nixos/testing-python: Add interactive variant support to makeTest
Date: Fri, 16 Sep 2022 18:45:03 +0000
Message-ID: <191540.patch.4ce93fbae87b@nixpkgs.nixlore.dev>
In-Reply-To: <191540@nixpkgs.nixlore.dev>
References: <191540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191540/commits/4ce93fbae87bac1b4054b4875d607bcc00ba92bb
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing-python.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index fd34fe23d767..c303b0bf17bc 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -47,6 +47,7 @@ rec {
           then builtins.unsafeGetAttrPos "description" meta
           else builtins.unsafeGetAttrPos "testScript" t)
     , extraPythonPackages ? (_ : [])
+    , interactive ? {}
     } @ t:
       runTest {
         imports = [
