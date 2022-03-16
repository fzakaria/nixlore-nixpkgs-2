From: "Roland Synnestvedt" <contact@rsynnest.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/unifi-video: convert int to string in default command
Date: Wed, 16 Mar 2022 07:27:13 +0000
Message-ID: <164377.patch.cb1c5dbb15f1@nixpkgs.nixlore.dev>
In-Reply-To: <164377@nixpkgs.nixlore.dev>
References: <164377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164377/commits/cb1c5dbb15f1c2f0802007c7ac661d371d00babf
X-GitHub-Login: rsynnest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/unifi-video.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/unifi-video.nix b/nixos/modules/services/video/unifi-video.nix
index 43208a9fe4cf..366a7111fde4 100644
--- a/nixos/modules/services/video/unifi-video.nix
+++ b/nixos/modules/services/video/unifi-video.nix
@@ -16,7 +16,7 @@ let
     -pidfile ${cfg.pidFile} \
     -procname unifi-video \
     -Djava.security.egd=file:/dev/./urandom \
-    -Xmx${cfg.maximumJavaHeapSize}M \
+    -Xmx${toString cfg.maximumJavaHeapSize}M \
     -Xss512K \
     -XX:+UseG1GC \
     -XX:+UseStringDeduplication \
