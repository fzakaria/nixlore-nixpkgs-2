From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] dosage: Add setuptools_scm build input
Date: Tue, 03 Aug 2021 11:18:54 +0000
Message-ID: <132535.patch.369d89289b9d@nixpkgs.nixlore.dev>
In-Reply-To: <132535@nixpkgs.nixlore.dev>
References: <132535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132535/commits/369d89289b9df7a4b5ff08a8b135064343f2c381
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/dosage/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/dosage/default.nix b/pkgs/applications/graphics/dosage/default.nix
index d2d4f2733f56..bb0ccd4a59c4 100644
--- a/pkgs/applications/graphics/dosage/default.nix
+++ b/pkgs/applications/graphics/dosage/default.nix
@@ -13,6 +13,8 @@ python3Packages.buildPythonApplication rec {
     pytestCheckHook pytest-xdist responses
   ];
 
+  nativeBuildInputs = with python3Packages; [ setuptools-scm ];
+
   propagatedBuildInputs = with python3Packages; [
     colorama imagesize lxml requests setuptools
   ];
