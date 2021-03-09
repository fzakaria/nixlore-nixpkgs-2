From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] pythonPackages.werkzeug: fix test execution, add empty maintainers field
Date: Tue, 09 Mar 2021 16:14:29 +0000
Message-ID: <115564.patch.8452e120f5c8@nixpkgs.nixlore.dev>
In-Reply-To: <115564@nixpkgs.nixlore.dev>
References: <115564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115564/commits/8452e120f5c848f7c1dff2712b5c5e1e9f14c028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb4edcd53afe..1ff55ede14a1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8719,7 +8719,9 @@ in {
 
   webthing = callPackage ../development/python-modules/webthing { };
 
-  werkzeug = callPackage ../development/python-modules/werkzeug { };
+  werkzeug = callPackage ../development/python-modules/werkzeug {
+    pytestCheckHook = self.pytest_6_1CheckHook;
+  };
 
   west = callPackage ../development/python-modules/west { };
 
