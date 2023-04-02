From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] [wip] experiment: add cmakeMinimalGcc
Date: Sun, 02 Apr 2023 13:48:47 +0000
Message-ID: <224368.patch.01f0ccc4d83d@nixpkgs.nixlore.dev>
In-Reply-To: <224368@nixpkgs.nixlore.dev>
References: <224368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224368/commits/01f0ccc4d83d95620aec56e28f4bf61339c90e15
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df369ff475be..6645babf06c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17739,6 +17739,11 @@ with pkgs;
     isBootstrap = true;
   };
 
+  cmakeMinimalGcc = callPackage ../development/tools/build-managers/cmake {
+    isBootstrap = true;
+    stdenv = gccStdenv;
+  };
+
   cmakeCurses = cmake.override {
     uiToolkits = [ "ncurses" ];
   };
