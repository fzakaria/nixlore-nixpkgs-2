From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/bind: add keyFiles option
Date: Thu, 01 Sep 2022 14:53:51 +0000
Message-ID: <189282.patch.a85a74c7647c@nixpkgs.nixlore.dev>
In-Reply-To: <189282@nixpkgs.nixlore.dev>
References: <189282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189282/commits/a85a74c7647cad864f0078975fc921d413e13f85
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/bind.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 630d1b20733b..2ba230f96dc9 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -47,6 +47,8 @@ let
   confFile = pkgs.writeText "named.conf"
     ''
       include "/etc/bind/rndc.key";
+      ${concatMapStrings (file: "include \"${file}\"" ) cfg.keyFiles};
+
       controls {
         inet 127.0.0.1 allow {localhost;} keys {"rndc-key";};
       };
@@ -142,6 +144,19 @@ in
         '';
       };
 
+      keyFiles = mkOption {
+	      default = [ ];
+	      type = types.listOf types.path;
+	      description = lib.mdDoc ''
+          A list of files containing additional configuration
+          to be included using the include directive. This option
+          allows to include configuration like TSIG keys without
+          exposing them to the nix store readable to any process.
+          Note that using this option will also disable configuration
+          checks at build time.
+	      '';
+      };
+
       forwarders = mkOption {
         default = config.networking.nameservers;
         defaultText = literalExpression "config.networking.nameservers";
