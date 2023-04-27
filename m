From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtrx: 8.5.0 -> 8.5.1
Date: Thu, 27 Apr 2023 22:17:37 +0000
Message-ID: <228613.patch.fbd71c4856cf@nixpkgs.nixlore.dev>
In-Reply-To: <228613@nixpkgs.nixlore.dev>
References: <228613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228613/commits/fbd71c4856cff61fe3fb1c82f13f1590f9069781
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/dtrx/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/compression/dtrx/default.nix b/pkgs/tools/compression/dtrx/default.nix
index 5a32db7c050e..074da03956dc 100644
--- a/pkgs/tools/compression/dtrx/default.nix
+++ b/pkgs/tools/compression/dtrx/default.nix
@@ -21,20 +21,15 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "dtrx";
-  version = "8.5.0";
+  version = "8.5.1";
 
   src = fetchFromGitHub {
     owner = "dtrx-py";
     repo = "dtrx";
     rev = "refs/tags/${version}";
-    sha256 = "sha256-jx2IHa7Ztg8Dbwgm8mSJQKtNpg0sg5axGssBMTAMDI0=";
+    sha256 = "sha256-KOHafmvl17IABlcBuE7isHVCIYRbA68Dna6rgiiWlkQ=";
   };
 
-  # https://github.com/dtrx-py/dtrx/issues/45
-  postPatch = ''
-    sed -i "s/platform==unsupported/# platform==unsupported/" setup.cfg
-  '';
-
   postInstall =
     let
       archivers = lib.makeBinPath (
