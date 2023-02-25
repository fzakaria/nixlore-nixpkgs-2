From: "Someone" <newkozlukov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] cudaPackages.cudatoolkit: refactor inheriting passthru.cc
Date: Sat, 25 Feb 2023 14:54:14 +0000
Message-ID: <218265.patch.c376c54f70b9@nixpkgs.nixlore.dev>
In-Reply-To: <218265@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265/commits/c376c54f70b91c68f6f2ddc90838b57a82b12ecd
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Connor Baker <ConnorBaker01@Gmail.com>
---
 pkgs/development/compilers/cudatoolkit/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
index e6d7cbc377cf..1195f7be7de6 100644
--- a/pkgs/development/compilers/cudatoolkit/common.nix
+++ b/pkgs/development/compilers/cudatoolkit/common.nix
@@ -272,7 +272,7 @@ backendStdenv.mkDerivation rec {
     popd
   '';
   passthru = {
-    cc = backendStdenv.cc;
+    inherit (backendStdenv) cc;
     majorMinorVersion = lib.versions.majorMinor version;
     majorVersion = lib.versions.majorMinor version;
   };
