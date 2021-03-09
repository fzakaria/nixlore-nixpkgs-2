From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.trio: fix tests
Date: Tue, 09 Mar 2021 01:07:59 +0000
Message-ID: <115468.patch.7620fbbf2b49@nixpkgs.nixlore.dev>
In-Reply-To: <115468@nixpkgs.nixlore.dev>
References: <115468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115468/commits/7620fbbf2b49fe53533a6a45616dec1098c436a3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 51d30203b714..b5e53fd2c36a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8133,7 +8133,9 @@ in {
 
   trimesh = callPackage ../development/python-modules/trimesh { };
 
-  trio = callPackage ../development/python-modules/trio { };
+  trio = callPackage ../development/python-modules/trio {
+    pytestCheckHook = self.pytestCheckHook.override { pytest = self.pytest_6_1; };
+  };
 
   trollius = callPackage ../development/python-modules/trollius { };
 
