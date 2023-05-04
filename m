From: "Paul TREHIOU" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/modules/virtualisation: fix manual
Date: Thu, 04 May 2023 11:20:06 +0000
Message-ID: <229880.patch.4c5c5228b3b5@nixpkgs.nixlore.dev>
In-Reply-To: <229880@nixpkgs.nixlore.dev>
References: <229880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229880/commits/4c5c5228b3b532a861cebae669ea652499b64149
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/oci-containers.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index e06d4c49cb2a..5c4482038747 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -100,6 +100,9 @@ let
         log-driver = mkOption {
           type = types.str;
           default = if cfg.backend == "podman" then "passthrough" else "journald";
+          defaultText = literalExpression ''
+            if cfg.backend == "podman" then "passthrough" else "journald";
+          '';
           description = lib.mdDoc ''
             Logging driver for the container.  The default of
             `"journald"` means that the container's logs will be
