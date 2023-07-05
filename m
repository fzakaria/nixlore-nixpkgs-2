From: "Philippe Schaaf" <philippe.schaaf@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTest: pass attrs via simpleTest/makeTest
Date: Wed, 05 Jul 2023 11:55:58 +0000
Message-ID: <241676.patch.4a36a7c5299a@nixpkgs.nixlore.dev>
In-Reply-To: <241676@nixpkgs.nixlore.dev>
References: <241676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241676/commits/4a36a7c5299a6100993c7f44f2a5983a32176936
X-GitHub-Login: snpschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pass all input attrs to allow setting
more options mentioned in the
[Test Options Reference](https://nixos.org/manual/nixos/stable/index.html#sec-test-options-reference)
when using simpleTest.

Signed-off-by: Philippe Schaaf <philippe.schaaf@secunet.com>
---
 nixos/lib/testing-python.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 4904ad6e3591..bcc1e59eafd2 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -55,6 +55,7 @@ rec {
           else builtins.unsafeGetAttrPos "testScript" t)
     , extraPythonPackages ? (_ : [])
     , interactive ? {}
+    , ...
     } @ t: let
     testConfig =
       (evalTest {
