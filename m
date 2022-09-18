From: =?utf-8?q?Jakub_Oko=C5=84ski?= <jakub@okonski.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rust-motd: fix systemd service checks
Date: Sun, 18 Sep 2022 21:19:07 +0000
Message-ID: <191854.patch.1655d5ab7a7a@nixpkgs.nixlore.dev>
In-Reply-To: <191854@nixpkgs.nixlore.dev>
References: <191854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191854/commits/1655d5ab7a7a259f53393a369459ff533fcce9e6
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By completely locking down RestrictAddressFamilies, the service
was unable to talk to systemd to check .service statuses.
---
 nixos/modules/programs/rust-motd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
index f89b5e038387..d5f1820ba752 100644
--- a/nixos/modules/programs/rust-motd.nix
+++ b/nixos/modules/programs/rust-motd.nix
@@ -69,7 +69,7 @@ in {
         ProtectKernelTunables = true;
         ProtectSystem = "full";
         StateDirectory = "rust-motd";
-        RestrictAddressFamilies = "none";
+        RestrictAddressFamilies = [ "AF_UNIX" ];
         RestrictNamespaces = true;
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
