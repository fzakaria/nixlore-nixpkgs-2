From: "legendofmiracles" <legendofmiracles@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] remove `with` expression
Date: Sun, 07 Nov 2021 00:33:59 +0000
Message-ID: <144955.patch.a2448316fd0d@nixpkgs.nixlore.dev>
In-Reply-To: <144955@nixpkgs.nixlore.dev>
References: <144955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144955/commits/a2448316fd0d7cbac13f3305885246ef2fa5890f
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pur/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pur/default.nix b/pkgs/development/python-modules/pur/default.nix
index 2334630c24cf..36b59f823c24 100644
--- a/pkgs/development/python-modules/pur/default.nix
+++ b/pkgs/development/python-modules/pur/default.nix
@@ -10,8 +10,8 @@ let
       click = self.callPackage ../../../development/python-modules/click/7.nix { };
     };
   };
+  inherit (py.pkgs) buildPythonPackage click pytestCheckHook;
 in
-with py.pkgs;
 
 buildPythonPackage rec {
   pname = "pur";
