From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cython: add patch to avoid triggering type-check assert for cyfuncs
Date: Tue, 07 Feb 2023 03:01:59 +0000
Message-ID: <215046.patch.dc7e9b2679ba@nixpkgs.nixlore.dev>
In-Reply-To: <215046@nixpkgs.nixlore.dev>
References: <215046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215046/commits/dc7e9b2679ba058d8cf137ff1ddd63be2f2010b3
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/Cython/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/Cython/default.nix b/pkgs/development/python-modules/Cython/default.nix
index 00aef53cc1b2..72fa6f6e81b2 100644
--- a/pkgs/development/python-modules/Cython/default.nix
+++ b/pkgs/development/python-modules/Cython/default.nix
@@ -63,6 +63,12 @@ in buildPythonPackage rec {
       url = "https://github.com/cython/cython/commit/e337825cdcf5e94d38ba06a0cb0188e99ce0cc92.patch";
       sha256 = "sha256-q0f63eetKrDpmP5Z4v8EuGxg26heSyp/62OYqhRoSso=";
     })
+    # Avoid triggering type-check assert for cyfuncs
+    # https://github.com/cython/cython/issues/4804
+    (fetchpatch {
+      url = "https://github.com/cython/cython/commit/8930130481f27502ecfc48b21d8eb13f49ba1353.patch";
+      hash = "sha256-InOvrM/p+5dgnq8dmy29bM305jCAjcHRi1EaFIy4hWk=";
+    })
   ];
 
   checkPhase = ''
