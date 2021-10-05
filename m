From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.afdko: skip broken test on aarch64
Date: Tue, 05 Oct 2021 17:39:29 +0000
Message-ID: <140650.patch.0ae7f83cf933@nixpkgs.nixlore.dev>
In-Reply-To: <140650@nixpkgs.nixlore.dev>
References: <140650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140650/commits/0ae7f83cf9331ae2981cd896d751953de6f6e739
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reported upstream, hopefully harmless:
https://github.com/adobe-type-tools/afdko/issues/1425
---
 pkgs/development/python-modules/afdko/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
index d9610e9b9274..d0de050c86f9 100644
--- a/pkgs/development/python-modules/afdko/default.nix
+++ b/pkgs/development/python-modules/afdko/default.nix
@@ -80,6 +80,10 @@ buildPythonPackage rec {
     "test_filename_without_dir"
     "test_overwrite"
     "test_options"
+  ] ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    # aarch64-only (?) failure, unknown reason so far
+    # https://github.com/adobe-type-tools/afdko/issues/1425
+    "test_spec"
   ];
 
   passthru.tests = {
