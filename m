From: =?utf-8?q?Andr=C3=A9?= <github@andre4all.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove service result check for oci-containers; fixes #249332
Date: Sat, 26 Aug 2023 13:51:25 +0000
Message-ID: <251600.patch.cdb4355aa656@nixpkgs.nixlore.dev>
In-Reply-To: <251600@nixpkgs.nixlore.dev>
References: <251600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251600/commits/cdb4355aa656608d694506ecdd3d1482ad9a0a6d
X-GitHub-Login: NomAnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The container would only be stopped when the service result was not "success".
This would cause the monitoring process to be killed together with the rest of the cgroup.
Killing the monitoring process could cause container processes to crash and coredump.
No check is present in the systemd units gennerated by `podman systemd generate`. The check is not needed because the stop action is not run if the unit failed to start.
---
 nixos/modules/virtualisation/oci-containers.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index a9f4ab77f866a..b4d0b02cd066f 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -284,8 +284,8 @@ let
     );
 
     preStop = if cfg.backend == "podman"
-      then "[ $SERVICE_RESULT = success ] || podman stop --ignore --cidfile=/run/podman-${escapedName}.ctr-id"
-      else "[ $SERVICE_RESULT = success ] || ${cfg.backend} stop ${name}";
+      then "podman stop --ignore --cidfile=/run/podman-${escapedName}.ctr-id"
+      else "${cfg.backend} stop ${name}";
     postStop =  if cfg.backend == "podman"
       then "podman rm -f --ignore --cidfile=/run/podman-${escapedName}.ctr-id"
       else "${cfg.backend} rm -f ${name} || true";
