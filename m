From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ev3dev2: fix build failure
Date: Mon, 19 Jun 2023 04:49:33 +0000
Message-ID: <238513.patch.00c8f6c061f2@nixpkgs.nixlore.dev>
In-Reply-To: <238513@nixpkgs.nixlore.dev>
References: <238513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238513/commits/00c8f6c061f2017c275eddbbc0fbfd4cc6e31317
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0eef6b580136f1ad38455d9a9496ab73b10d2942)
---
 pkgs/development/python-modules/ev3dev2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ev3dev2/default.nix b/pkgs/development/python-modules/ev3dev2/default.nix
index 5afbb7da655f..dc4720e8f903 100644
--- a/pkgs/development/python-modules/ev3dev2/default.nix
+++ b/pkgs/development/python-modules/ev3dev2/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
-    echo "${version}\n" > RELEASE-VERSION
+    echo "${version}" > RELEASE-VERSION
   '';
 
   propagatedBuildInputs = [ pillow ];
