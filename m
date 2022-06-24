From: "Ryan Rix" <ryan@whatthefuck.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] vpype and vsketch are installed as python applications from all-packages
Date: Fri, 24 Jun 2022 23:39:35 +0000
Message-ID: <178901.patch.2cd2ff81be8d@nixpkgs.nixlore.dev>
In-Reply-To: <178901@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901/commits/2cd2ff81be8ded32a58e4cccce47a177474f9561
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eebedfc7ea73..f3a96375b124 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35621,7 +35621,7 @@ with pkgs;
 
   mictray = callPackage ../tools/audio/mictray { };
 
-  vpype = python3Packages.callPackage ../applications/graphics/vpype { };
+  vpype = with python3Packages; toPythonApplication (callPackage ../applications/graphics/vpype { });
 
-  vsketch = python3Packages.callPackage ../applications/graphics/vsketch { };
+  vsketch = with python3Packages; toPythonApplication (callPackage ../applications/graphics/vsketch { });
 }
