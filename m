From: "Simon Thoby" <git@nightmared.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] nixos/services/torrent/transmission.nix: add the web UI files to apparmor allowed paths
Date: Thu, 01 Jul 2021 06:21:36 +0000
Message-ID: <128850.patch.9d0a88e91fb3@nixpkgs.nixlore.dev>
In-Reply-To: <128850@nixpkgs.nixlore.dev>
References: <128850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128850/commits/9d0a88e91fb35c73055275a7aa0c42a07e1176f4
X-GitHub-Login: heisenberg33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f02264af8244de928c9c72bba3bbd35d2ccb0de4)
---
 pkgs/applications/networking/p2p/transmission/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
index cfccff689fe0..1efa9ec76da7 100644
--- a/pkgs/applications/networking/p2p/transmission/default.nix
+++ b/pkgs/applications/networking/p2p/transmission/default.nix
@@ -98,6 +98,8 @@ in stdenv.mkDerivation {
       rwk /tmp/tr_session_id_*,
       r /run/systemd/resolve/stub-resolv.conf,
 
+      r $out/share/transmission/web/**,
+
       include <local/bin.transmission-daemon>
     }
     EOF
