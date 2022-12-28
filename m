From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python310Packages.distrax: mark as broken
Date: Wed, 28 Dec 2022 19:32:57 +0000
Message-ID: <208143.patch.c2a92301eef7@nixpkgs.nixlore.dev>
In-Reply-To: <208143@nixpkgs.nixlore.dev>
References: <208143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208143/commits/c2a92301eef731b6253d4bd5510f4c90e18fca1e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/distrax/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/distrax/default.nix b/pkgs/development/python-modules/distrax/default.nix
index be277f97ba5e..6ca29f81c622 100644
--- a/pkgs/development/python-modules/distrax/default.nix
+++ b/pkgs/development/python-modules/distrax/default.nix
@@ -6,7 +6,8 @@
 , chex
 , dm-haiku
 , pytestCheckHook
-, jaxlib }:
+, jaxlib
+}:
 
 buildPythonPackage rec {
   pname = "distrax";
@@ -53,5 +54,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/deepmind/distrax";
     license = licenses.asl20;
     maintainers = with maintainers; [ onny ];
+    # Broken on all platforms (starting 2022-07-27)
+    broken = true;
   };
 }
