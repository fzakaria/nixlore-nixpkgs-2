From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jaxlib-bin: comment explaining cudatoolkit dependency
Date: Fri, 18 Feb 2022 21:29:42 +0000
Message-ID: <160772.patch.ab9d59200c07@nixpkgs.nixlore.dev>
In-Reply-To: <160772@nixpkgs.nixlore.dev>
References: <160772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160772/commits/ab9d59200c0770c0f000e00a360a48d14dceb644
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaxlib/bin.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
index 6e70b24f67da..3504c6bf3204 100644
--- a/pkgs/development/python-modules/jaxlib/bin.nix
+++ b/pkgs/development/python-modules/jaxlib/bin.nix
@@ -97,7 +97,8 @@ buildPythonPackage rec {
     done
   '';
 
-  # pip dependencies and optionally cudatoolkit.
+  # pip dependencies and optionally cudatoolkit. Note that cudatoolkit is
+  # necessary since jaxlib looks for "ptxas" in $PATH.
   propagatedBuildInputs = [ absl-py flatbuffers scipy ] ++ lib.optional cudaSupport cudatoolkit_11;
 
   pythonImportsCheck = [ "jaxlib" ];
