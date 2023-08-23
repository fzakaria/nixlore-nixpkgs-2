From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] python3.pkgs.newversion: remove setuptools dependency
Date: Wed, 23 Aug 2023 06:31:14 +0000
Message-ID: <250905.patch.2b83a561808d@nixpkgs.nixlore.dev>
In-Reply-To: <250905@nixpkgs.nixlore.dev>
References: <250905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250905/commits/2b83a561808d6a079d474e3c4a6f5a400e0313aa
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/newversion/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/newversion/default.nix b/pkgs/development/python-modules/newversion/default.nix
index f1643b9f21cb3..e3283a4eb9e2f 100644
--- a/pkgs/development/python-modules/newversion/default.nix
+++ b/pkgs/development/python-modules/newversion/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, fetchpatch
 , packaging
 , poetry-core
 , pytestCheckHook
@@ -22,6 +23,15 @@ buildPythonPackage rec {
     hash = "sha256-27HWMzSzyAbiOW7OUhlupRWIVJG6DrpXObXmxlCsmxU=";
   };
 
+  patches = [
+    # https://github.com/vemel/newversion/pull/9
+    (fetchpatch {
+      name = "remove-setuptools-dependency.patch";
+      url = "https://github.com/vemel/newversion/commit/b50562671029dd6834bc7a8ad0dd3f9e0fbdfc1d.patch";
+      hash = "sha256-6dXVQ9Hk0/EfSwPbW19ZV8MAFcSx+ZRO5G94kbh23GM=";
+    })
+  ];
+
   nativeBuildInputs = [
     poetry-core
   ];
