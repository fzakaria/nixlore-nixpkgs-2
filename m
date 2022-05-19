From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/43] blender: mark broken on x86_64-darwin
Date: Thu, 19 May 2022 21:04:22 +0000
Message-ID: <173671.patch.53d8d816565a@nixpkgs.nixlore.dev>
In-Reply-To: <173671@nixpkgs.nixlore.dev>
References: <173671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173671/commits/53d8d816565a373f5f5e2173b299e0f370e91175
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
