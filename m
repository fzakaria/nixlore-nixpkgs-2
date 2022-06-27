From: "Torsten Schmits" <git@tryp.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-driver: Install windows libraries needed by Proton to support DLSS
Date: Mon, 27 Jun 2022 16:36:18 +0000
Message-ID: <179355.patch.160aaf5dd3a7@nixpkgs.nixlore.dev>
In-Reply-To: <179355@nixpkgs.nixlore.dev>
References: <179355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179355/commits/160aaf5dd3a74d708e8a1478e98835c38f7ca8cc
X-GitHub-Login: tek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/177533
---
 pkgs/os-specific/linux/nvidia-x11/builder.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
index da41837cfc2e..a53e57231650 100755
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ b/pkgs/os-specific/linux/nvidia-x11/builder.sh
@@ -119,6 +119,10 @@ installPhase() {
             fi
         fi
 
+        # Install libraries needed by Proton to support DLSS
+        install -Dm644 nvngx.dll $i/lib/nvidia/wine/
+        install -Dm644 _nvngx.dll $i/lib/nvidia/wine/
+
     done
 
     if [ -n "$bin" ]; then
