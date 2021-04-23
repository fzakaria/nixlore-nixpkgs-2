From: "Aiken Cairncross" <acairncross@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] or-tools: Fix evaluation error
Date: Fri, 23 Apr 2021 18:36:25 +0000
Message-ID: <120441.patch.226b6479983e@nixpkgs.nixlore.dev>
In-Reply-To: <120441@nixpkgs.nixlore.dev>
References: <120441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120441/commits/226b6479983ed4dfc1df20508a6e405213464031
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 75dc83b72562..3025faa96ede 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28951,6 +28951,7 @@ in
   osi = callPackage ../development/libraries/science/math/osi { };
 
   or-tools = callPackage ../development/libraries/science/math/or-tools {
+    python = python3;
     abseil-cpp = abseil-cpp.override { static = true; };
   };
 
