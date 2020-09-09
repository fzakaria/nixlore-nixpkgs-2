From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vtk: vtk = vtk_9
Date: Wed, 09 Sep 2020 03:28:46 +0000
Message-ID: <97499.patch.16393d2e8bc3@nixpkgs.nixlore.dev>
In-Reply-To: <97499@nixpkgs.nixlore.dev>
References: <97499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97499/commits/16393d2e8bc387af3201a52fbed1be658f6eea3b
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 71723b1b2d87..70d50c0eca5f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7341,10 +7341,10 @@ in {
 
   vsts-cd-manager = callPackage ../development/python-modules/vsts-cd-manager { };
 
-  vtk = toPythonModule (pkgs.vtk_7.override {
+  vtk = disabledIf isPy27 (toPythonModule (pkgs.vtk_9.override {
     inherit (self) python;
     enablePython = true;
-  });
+  }));
 
   vultr = callPackage ../development/python-modules/vultr { };
 
