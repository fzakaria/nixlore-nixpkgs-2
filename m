From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/57] nixos/testing-python: Add interactive variant support to makeTest
Date: Mon, 04 Jul 2022 02:13:30 +0000
Message-ID: <180071.patch.9175617a9a5e@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/9175617a9a5ef0aa1033163f89f3aa14e1cb5662
X-GitHub-Login: andrew-hoff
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
