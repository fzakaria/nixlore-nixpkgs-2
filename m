From: "Sage Raflik" <neonfuz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dwm: restored config patch interface
Date: Tue, 08 Jun 2021 01:17:24 +0000
Message-ID: <126139.patch.0b1af950c19f@nixpkgs.nixlore.dev>
In-Reply-To: <126139@nixpkgs.nixlore.dev>
References: <126139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126139/commits/0b1af950c19f722292dd1a9d9ce0b893e35ab5fc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e9a1ab020cfdfb3cce4a88a8da118729e319645)
---
 pkgs/top-level/all-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a161dee933f9..2bca61029b6c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23093,7 +23093,11 @@ in
 
   dwl = callPackage ../applications/window-managers/dwl { };
 
-  dwm = callPackage ../applications/window-managers/dwm { };
+  dwm = callPackage ../applications/window-managers/dwm {
+    # dwm is configured entirely through source modification. Allow users to
+    # specify patches through nixpkgs.config.dwm.patches
+    patches = config.dwm.patches or [];
+  };
 
   dwmblocks = callPackage ../applications/misc/dwmblocks { };
 
