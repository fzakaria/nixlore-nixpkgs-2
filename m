From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/43] blender: mark broken on x86_64-darwin
Date: Mon, 30 May 2022 12:21:00 +0000
Message-ID: <175472.patch.528ab12cb744@nixpkgs.nixlore.dev>
In-Reply-To: <175472@nixpkgs.nixlore.dev>
References: <175472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175472/commits/528ab12cb744b3213946352d0f5325906e59a3d1
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 53d8d816565a373f5f5e2173b299e0f370e91175)
---
 pkgs/applications/misc/blender/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index 2e3ff53550a9..f6d8bf747ac5 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -166,6 +166,8 @@ stdenv.mkDerivation rec {
     # OptiX, enabled with cudaSupport, is non-free.
     license = with licenses; [ gpl2Plus ] ++ optional cudaSupport unfree;
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    # darwin.patch doesn't apply anymore, might need update
+    broken = (stdenv.isDarwin && stdenv.isx86_64);
     maintainers = with maintainers; [ goibhniu veprbl ];
   };
 }
