From: "mlyxshi" <mlyxdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix podman-auto-update
Date: Wed, 26 Oct 2022 18:02:26 +0000
Message-ID: <197950.patch.b7231004164a@nixpkgs.nixlore.dev>
In-Reply-To: <197950@nixpkgs.nixlore.dev>
References: <197950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197950/commits/b7231004164a3e954b1972c57aa6d748f768da2b
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

set PODMAN_SYSTEMD_UNIT to %n
---
 nixos/modules/virtualisation/oci-containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index 61066c3cbd75..6385f72c691d 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -308,7 +308,7 @@ let
       TimeoutStopSec = 120;
       Restart = "always";
     } // optionalAttrs (cfg.backend == "podman") {
-      Environment="PODMAN_SYSTEMD_UNIT=podman-${name}.service";
+      Environment="PODMAN_SYSTEMD_UNIT=%n";
       Type="notify";
       NotifyAccess="all";
     };
