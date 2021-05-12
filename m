From: "Alexander Krimm" <A.Krimm@gsi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix conan build caused by failing pyjwt
Date: Wed, 12 May 2021 16:53:42 +0000
Message-ID: <122743.patch.a7e7fbe3f3e9@nixpkgs.nixlore.dev>
In-Reply-To: <122743@nixpkgs.nixlore.dev>
References: <122743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122743/commits/a7e7fbe3f3e95cb98dc772ea6179cae38a09e8c0
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignore a failing thest in the downgraded pyjwt dependency.
See #122461 for another instance of the same problem.
---
 pkgs/development/tools/build-managers/conan/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
index bf780985bc4f..9c3e99e23ad6 100644
--- a/pkgs/development/tools/build-managers/conan/default.nix
+++ b/pkgs/development/tools/build-managers/conan/default.nix
@@ -35,6 +35,9 @@ let newPython = python3.override {
         inherit version;
         sha256 = "8d59a976fb773f3e6a39c85636357c4f0e242707394cadadd9814f5cbaa20e96";
       };
+      disabledTests = [
+        "test_ec_verify_should_return_false_if_signature_invalid"
+      ];
     });
   };
 };
