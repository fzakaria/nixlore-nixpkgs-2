From: "Paul TREHIOU" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/modules/virtualisation: improve podman systemd units
Date: Thu, 04 May 2023 11:20:05 +0000
Message-ID: <229880.patch.c7c1fae9c498@nixpkgs.nixlore.dev>
In-Reply-To: <229880@nixpkgs.nixlore.dev>
References: <229880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229880/commits/c7c1fae9c4982d99db0ba9cf340304bb2455a936
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

default log-driver to passthrough to directly mount stdout in the container and use split cgroup to create separate cgroup for conmon and for container
---
 nixos/modules/virtualisation/oci-containers.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index a9f4ab77f866..e06d4c49cb2a 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -99,7 +99,7 @@ let
 
         log-driver = mkOption {
           type = types.str;
-          default = "journald";
+          default = if cfg.backend == "podman" then "passthrough" else "journald";
           description = lib.mdDoc ''
             Logging driver for the container.  The default of
             `"journald"` means that the container's logs will be
@@ -268,7 +268,7 @@ let
       "--entrypoint=${escapeShellArg container.entrypoint}"
       ++ lib.optionals (cfg.backend == "podman") [
         "--cidfile=/run/podman-${escapedName}.ctr-id"
-        "--cgroups=no-conmon"
+        "--cgroups=split"
         "--sdnotify=conmon"
         "-d"
         "--replace"
@@ -314,6 +314,9 @@ let
       Environment="PODMAN_SYSTEMD_UNIT=podman-${name}.service";
       Type="notify";
       NotifyAccess="all";
+      Delegate="yes";
+      StandardOutput="journal";
+      StandardError="journal";
     };
   };
 
