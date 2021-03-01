From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/anbox: remove systemd-udev-settle
Date: Mon, 01 Mar 2021 18:32:00 +0000
Message-ID: <114772.patch.879fcdf7784c@nixpkgs.nixlore.dev>
In-Reply-To: <114772@nixpkgs.nixlore.dev>
References: <114772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114772/commits/879fcdf7784c611d3e24ca0bb994c3abf7290905
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The anbox session manager seems to start without issues when
systemd-udev-settle is masked or the dependency removed.
---
 nixos/modules/virtualisation/anbox.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/virtualisation/anbox.nix b/nixos/modules/virtualisation/anbox.nix
index da5df3580734..7b096bd1a9fb 100644
--- a/nixos/modules/virtualisation/anbox.nix
+++ b/nixos/modules/virtualisation/anbox.nix
@@ -98,7 +98,6 @@ in
       environment.XDG_RUNTIME_DIR="${anboxloc}";
 
       wantedBy = [ "multi-user.target" ];
-      after = [ "systemd-udev-settle.service" ];
       preStart = let
         initsh = pkgs.writeText "nixos-init" (''
           #!/system/bin/sh
