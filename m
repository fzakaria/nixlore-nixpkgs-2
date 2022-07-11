From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nvidia_x11: fix build failure due to wrong install args
Date: Mon, 11 Jul 2022 05:01:08 +0000
Message-ID: <181047.patch.afd8c1ca500e@nixpkgs.nixlore.dev>
In-Reply-To: <181047@nixpkgs.nixlore.dev>
References: <181047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181047/commits/afd8c1ca500e79d77bc2edc15c77a901093f1a2d
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/pull/179355
---
 pkgs/os-specific/linux/nvidia-x11/builder.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
index a53e57231650..9d6916be58c0 100755
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ b/pkgs/os-specific/linux/nvidia-x11/builder.sh
@@ -120,8 +120,7 @@ installPhase() {
         fi
 
         # Install libraries needed by Proton to support DLSS
-        install -Dm644 nvngx.dll $i/lib/nvidia/wine/
-        install -Dm644 _nvngx.dll $i/lib/nvidia/wine/
+        install -Dm644 -t $i/lib/nvidia/wine/ nvngx.dll _nvngx.dll
 
     done
 
