From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Firejail module: exposed wrappedBins
Date: Thu, 08 Jul 2021 23:16:11 +0000
Message-ID: <129700.patch.68710f93a94d@nixpkgs.nixlore.dev>
In-Reply-To: <129700@nixpkgs.nixlore.dev>
References: <129700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129700/commits/68710f93a94d9db27b281fd4069ee9d7927f4249
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/firejail.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
index ad4ef1a39459..b2dc8539328d 100644
--- a/nixos/modules/programs/firejail.nix
+++ b/nixos/modules/programs/firejail.nix
@@ -78,11 +78,20 @@ in {
         not wrapped if they specify the absolute path to the binary.
       '';
     };
+    package = mkOption {
+      type = types.package;
+      description = ''
+        Generated package containing wrapped binaries. This option is readonly.
+      '';
+      readOnly = true;
+    };
   };
 
   config = mkIf cfg.enable {
     security.wrappers.firejail.source = "${lib.getBin pkgs.firejail}/bin/firejail";
 
+    programs.firejail.package = wrappedBins;
+
     environment.systemPackages = [ pkgs.firejail ] ++ [ wrappedBins ];
   };
 
