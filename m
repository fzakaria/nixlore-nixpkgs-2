From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/79] nixos/containers-next: assert that networkd is used
Date: Tue, 05 Oct 2021 19:46:56 +0000
Message-ID: <140669.patch.9f8093107208@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/9f8093107208ccf0cc69cd2c4ee30ad586f362a3
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers-next/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
index e70634ca1b18..a5772e4971d5 100644
--- a/nixos/modules/virtualisation/containers-next/default.nix
+++ b/nixos/modules/virtualisation/containers-next/default.nix
@@ -450,6 +450,9 @@ in {
           Cannot start containers inside a container!
         '';
       }
+      { assertion = config.networking.useNetworkd;
+        description = "Only networkd is supported!";
+      }
     ] ++ (flip concatMap (attrNames config.nixos.containers.instances) (n: let inst = cfg.${n}; in [
       { assertion = inst.zone != null -> (config.nixos.containers.zones != null && config.nixos.containers.zones ? ${inst.zone});
         message = ''
