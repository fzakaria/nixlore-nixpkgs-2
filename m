From: "Aneesh Agrawal" <aneeshusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/samba: Requires shares to be mounted
Date: Tue, 29 Sep 2020 05:41:16 +0000
Message-ID: <99065.patch.f3be4b58c963@nixpkgs.nixlore.dev>
In-Reply-To: <99065@nixpkgs.nixlore.dev>
References: <99065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99065/commits/f3be4b58c9638cad4a4ca7440d8038a02d68aee3
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful in case the shares live e.g. on an external disk
or other location which is a `noauto` mount.
---
 nixos/modules/services/network-filesystems/samba.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index 7d3c601d6cd5..7b2846dd4306 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -235,7 +235,9 @@ in
           # Refer to https://github.com/samba-team/samba/tree/master/packaging/systemd
           # for correct use with systemd
           services = {
-            samba-smbd = daemonService "smbd" "";
+            samba-smbd = daemonService "smbd" "" // {
+              unitConfig.RequiresMountsFor = mapAttrsToList (_: share: share.path) cfg.shares;
+            };
             samba-nmbd = mkIf cfg.enableNmbd (daemonService "nmbd" "");
             samba-winbindd = mkIf cfg.enableWinbindd (daemonService "winbindd" "");
           };
