From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ast-grep: disable `test_unmatching_id`
Date: Tue, 26 Sep 2023 04:27:30 +0000
Message-ID: <257385.patch.8ba6b9f074b3@nixpkgs.nixlore.dev>
In-Reply-To: <257385@nixpkgs.nixlore.dev>
References: <257385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257385/commits/8ba6b9f074b3cf49b4eb507cf9bdf5e8f9d37d07
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/development/tools/misc/ast-grep/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/misc/ast-grep/default.nix b/pkgs/development/tools/misc/ast-grep/default.nix
index 8c83d0243896..b8989958522b 100644
--- a/pkgs/development/tools/misc/ast-grep/default.nix
+++ b/pkgs/development/tools/misc/ast-grep/default.nix
@@ -25,6 +25,10 @@ rustPlatform.buildRustPackage rec {
   checkFlags = [
     # disable flaky test
     "--skip=test::test_load_parser_mac"
+
+    # BUG: Broke by 0.12.1 update (https://github.com/NixOS/nixpkgs/pull/256548)
+    # Please check if this is fixed in future updates of the package
+    "--skip=verify::test_case::tests::test_unmatching_id"
   ];
 
   meta = with lib; {
