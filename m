From: "HaeNoe" <programmierhaenoe@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oci-containers: add labels option
Date: Thu, 05 Oct 2023 18:10:12 +0000
Message-ID: <259231.patch.4a95504732c8@nixpkgs.nixlore.dev>
In-Reply-To: <259231@nixpkgs.nixlore.dev>
References: <259231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259231/commits/4a95504732c881b4b9689afbc4e2ae4a5b81a452
X-GitHub-Login: haenoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/oci-containers.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index a9f4ab77f866..d6e72be902ad 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -66,6 +66,15 @@ let
           '';
         };
 
+        labels = mkOption {
+          type = with types; listOf str;
+          default = [];
+          description = lib.mdDoc "Labels to attach to the container at runtime.";
+          example = literalExpression ''
+            [ "com.example.foo=bar" ]
+          '';
+        };
+
         entrypoint = mkOption {
           type = with types; nullOr str;
           description = lib.mdDoc "Override the default entrypoint of the image.";
@@ -277,6 +286,7 @@ let
       ++ map (p: "-p ${escapeShellArg p}") container.ports
       ++ optional (container.user != null) "-u ${escapeShellArg container.user}"
       ++ map (v: "-v ${escapeShellArg v}") container.volumes
+      ++ map(l: "-l ${escapedName l}") container.labels
       ++ optional (container.workdir != null) "-w ${escapeShellArg container.workdir}"
       ++ map escapeShellArg container.extraOptions
       ++ [container.image]
