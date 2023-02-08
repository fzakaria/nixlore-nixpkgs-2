From: "Jente Hidskes Ankarberg" <jente@griffin.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] foundationdb: add pkg-config to help find libraries
Date: Wed, 08 Feb 2023 16:31:55 +0000
Message-ID: <215336.patch.79c547bb97e9@nixpkgs.nixlore.dev>
In-Reply-To: <215336@nixpkgs.nixlore.dev>
References: <215336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215336/commits/79c547bb97e9b5a2d2565c0549d821c50b358156
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/foundationdb/cmake.nix   | 3 ++-
 pkgs/servers/foundationdb/default.nix | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/foundationdb/cmake.nix b/pkgs/servers/foundationdb/cmake.nix
index 3d1ef3678759..c989f6668989 100644
--- a/pkgs/servers/foundationdb/cmake.nix
+++ b/pkgs/servers/foundationdb/cmake.nix
@@ -2,6 +2,7 @@
 
 { lib, fetchFromGitHub
 , cmake, ninja, boost, python3, openjdk, mono, libressl
+, pkg-config
 
 , gccStdenv, llvmPackages
 , useClang ? false
@@ -30,7 +31,7 @@ let
         };
 
         buildInputs = [ libressl boost ];
-        nativeBuildInputs = [ cmake ninja python3 openjdk mono ]
+        nativeBuildInputs = [ pkg-config cmake ninja python3 openjdk mono ]
           ++ lib.optionals useClang [ llvmPackages.lld ];
 
         separateDebugInfo = true;
diff --git a/pkgs/servers/foundationdb/default.nix b/pkgs/servers/foundationdb/default.nix
index 3ca15ee6cc6e..383efee182c3 100644
--- a/pkgs/servers/foundationdb/default.nix
+++ b/pkgs/servers/foundationdb/default.nix
@@ -3,6 +3,7 @@
 
 , cmake, ninja, which, findutils, m4, gawk
 , python2, python3, openjdk, mono, libressl, boost168
+, pkg-config
 }@args:
 
 let
