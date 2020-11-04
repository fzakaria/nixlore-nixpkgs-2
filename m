From: "Ramses" <141248+R-VdP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oci-containers: restore ability to easily view the container output in the logs
Date: Wed, 04 Nov 2020 15:05:00 +0000
Message-ID: <102769.patch.b776210fba72@nixpkgs.nixlore.dev>
In-Reply-To: <102769@nixpkgs.nixlore.dev>
References: <102769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102769/commits/b776210fba727720074b0703e0e92a23796e9ecb
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #102768.
Allows the usage of `journalctl -u` to easily view the logs for a container managed by this module.
---
 nixos/modules/virtualisation/oci-containers.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index 2dd15e3aba45..411a01263f3f 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -249,9 +249,6 @@ let
     postStop = "${cfg.backend} rm -f ${name} || true";
 
     serviceConfig = {
-      StandardOutput = "null";
-      StandardError = "null";
-
       ### There is no generalized way of supporting `reload` for docker
       ### containers. Some containers may respond well to SIGHUP sent to their
       ### init process, but it is not guaranteed; some apps have other reload
