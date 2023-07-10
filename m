From: "Noel Gisler" <noel.gisler@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Programs.SSH: added identityAgent Option
Date: Mon, 10 Jul 2023 14:14:58 +0000
Message-ID: <242651.patch.3fcc80df2f5d@nixpkgs.nixlore.dev>
In-Reply-To: <242651@nixpkgs.nixlore.dev>
References: <242651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242651/commits/3fcc80df2f5d899e4e563eb515d3eef3e49185fc
X-GitHub-Login: NoelGisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ssh.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index 7c85d1e7c3d5..1d815a5d34ff 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -274,6 +274,15 @@ in
           for data integrity protection.
         '';
       };
+      identityAgent = mkOption {
+        type = types.nullOr (types.listOf types.str);
+        default = null;
+        example = [ " ~/.1password/agent.sock " ];
+        description = lib.mdDoc ''
+          Specifies the IdentityAgent that SSH is supposed to use, to allow you to use a different IdentityProvider,
+          such as 1Password
+        '';
+      };
     };
 
   };
@@ -316,6 +325,7 @@ in
         ${optionalString (cfg.kexAlgorithms != null) "KexAlgorithms ${concatStringsSep "," cfg.kexAlgorithms}"}
         ${optionalString (cfg.ciphers != null) "Ciphers ${concatStringsSep "," cfg.ciphers}"}
         ${optionalString (cfg.macs != null) "MACs ${concatStringsSep "," cfg.macs}"}
+        ${optionalString (cfg.identityAgent != null) "IdentityAgent ${concatStringsSep "," cfg.identityAgent}"}
       '';
 
     environment.etc."ssh/ssh_known_hosts".text = knownHostsText;
