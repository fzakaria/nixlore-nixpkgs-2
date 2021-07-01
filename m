From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.readme_renderer: fix build
Date: Thu, 01 Jul 2021 16:41:49 +0000
Message-ID: <128903.patch.af7ff3329843@nixpkgs.nixlore.dev>
In-Reply-To: <128903@nixpkgs.nixlore.dev>
References: <128903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128903/commits/af7ff3329843d54d73aeb8c19e9a41d55c3d1666
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/readme_renderer/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/readme_renderer/default.nix b/pkgs/development/python-modules/readme_renderer/default.nix
index 0d22a0c56c9f..8efa428d23fa 100644
--- a/pkgs/development/python-modules/readme_renderer/default.nix
+++ b/pkgs/development/python-modules/readme_renderer/default.nix
@@ -34,6 +34,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # https://github.com/pypa/readme_renderer/pull/206
+    "test_md_fixtures"
+  ];
+
   pythonImportsCheck = [ "readme_renderer" ];
 
   meta = with lib; {
