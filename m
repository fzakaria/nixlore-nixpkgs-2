From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.pytorch: symlinkJoin with cudaVersion
Date: Fri, 15 Apr 2022 03:02:52 +0000
Message-ID: <168745.patch.721ed638693a@nixpkgs.nixlore.dev>
In-Reply-To: <168745@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745/commits/721ed638693a839d256cb71e35c7ce6d9b98d628
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytorch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
index 195dc5619adf..817dcd1b44d4 100644
--- a/pkgs/development/python-modules/pytorch/default.nix
+++ b/pkgs/development/python-modules/pytorch/default.nix
@@ -54,7 +54,7 @@ let
   inherit (cudaPackages.cudatoolkit) cc;
 
   cudatoolkit_joined = symlinkJoin {
-    name = "cudatoolkit-root";
+    name = "cudatoolkit-root-${cudaPackages.cudaVersion}";
 
     # The list of required cuda redist packages can be found e.g.
     # at https://github.com/pytorch/pytorch/blob/b09769992f83f94150eaef2ab9d03c37b36da159/cmake/Summary.cmake#L85
