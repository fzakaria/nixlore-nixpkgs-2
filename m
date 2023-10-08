From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] transmission_4: fix web UI path in AppArmor rules
Date: Sun, 08 Oct 2023 00:59:34 +0000
Message-ID: <259663.patch.922c530087f0@nixpkgs.nixlore.dev>
In-Reply-To: <259663@nixpkgs.nixlore.dev>
References: <259663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259663/commits/922c530087f04e5f076addf274628e0bd5d4d4da
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The web UI directory was renamed from transmission/web in 3.00 [1] to
transmission/public_html in 4.0.0 [2]. This change updates the AppArmor
rules to fix the web UI when AppArmor is enabled.

[1]: https://github.com/transmission/transmission/blob/3.00/libtransmission/platform.c#L627
[2]: https://github.com/transmission/transmission/blob/4.0.x/libtransmission/platform.cc#L324
---
 pkgs/applications/networking/p2p/transmission/4.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index 78f5b6cf2543..68a072687cc1 100644
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ b/pkgs/applications/networking/p2p/transmission/4.nix
@@ -134,7 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
       r @{PROC}/@{pid}/mounts,
       rwk /tmp/tr_session_id_*,
 
-      r $out/share/transmission/web/**,
+      r $out/share/transmission/public_html/**,
 
       include <local/bin.transmission-daemon>
     }
