From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] buildFHSUserEnvBubblewrap: try to mount vulkan icds
Date: Wed, 02 Feb 2022 22:26:19 +0000
Message-ID: <157907.patch.fa794e437039@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907/commits/fa794e43703991277e7b1941168f3b68e46384ba
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
index 572135fabcaf..558b9ddead88 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
@@ -81,7 +81,13 @@ let
   createLdConfCache = ''
     cat > /etc/ld.so.conf <<EOF
     /run/opengl-driver/lib
+    /run/opengl-driver/lib/dri
+    /run/opengl-driver/lib/gbm
+    /run/opengl-driver/lib/vdpau
     /run/opengl-driver-32/lib
+    /run/opengl-driver-32/lib/dri
+    /run/opengl-driver-32/lib/gbm
+    /run/opengl-driver-32/lib/vdpau
     /lib
     /lib/x86_64-linux-gnu
     /lib64
