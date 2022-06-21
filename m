From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conan: mark insecure
Date: Tue, 21 Jun 2022 04:45:13 +0000
Message-ID: <178400.patch.80f1dbde8847@nixpkgs.nixlore.dev>
In-Reply-To: <178400@nixpkgs.nixlore.dev>
References: <178400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178400/commits/80f1dbde8847264a232bd7873ea55c99f1cb8c99
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version Conan pins PyJWT to is vulnerable to CVE-2022-29217.
---
 pkgs/development/tools/build-managers/conan/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
index 78e54028cc9c..9d39e4547be3 100644
--- a/pkgs/development/tools/build-managers/conan/default.nix
+++ b/pkgs/development/tools/build-managers/conan/default.nix
@@ -31,6 +31,11 @@ let newPython = python3.override {
       disabledTests = [
         "test_ec_verify_should_return_false_if_signature_invalid"
       ];
+      meta = oldAttrs.meta // {
+        knownVulnerabilities = [
+          "CVE-2022-29217"
+        ];
+      };
     });
     distro = super.distro.overridePythonAttrs (oldAttrs: rec {
       version = "1.5.0";
