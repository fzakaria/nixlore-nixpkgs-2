From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.ambee: don't re-distribute package
Date: Sat, 12 Jun 2021 15:32:32 +0000
Message-ID: <126678.patch.f805f10058cf@nixpkgs.nixlore.dev>
In-Reply-To: <126678@nixpkgs.nixlore.dev>
References: <126678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126678/commits/f805f10058cfaf62e208c4c22f6d1a727c203ace
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/NixOS/nixpkgs/issues/126677
---
 pkgs/development/python-modules/ambee/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/ambee/default.nix b/pkgs/development/python-modules/ambee/default.nix
index b6fe6851aead..e05cd4742e64 100644
--- a/pkgs/development/python-modules/ambee/default.nix
+++ b/pkgs/development/python-modules/ambee/default.nix
@@ -52,5 +52,8 @@ buildPythonPackage rec {
     homepage = "https://github.com/frenck/python-ambee";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];
+    # upstream don't want us to re-distribute this library:
+    # https://github.com/NixOS/nixpkgs/pull/126326#issuecomment-860066627
+    hydraPlatforms = [];
   };
 }
