From: "Thibault Polge" <thibault@thb.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pcscd: Correctly install pcsclite (fix #121121)
Date: Fri, 30 Apr 2021 08:25:01 +0000
Message-ID: <121246.patch.71d929174285@nixpkgs.nixlore.dev>
In-Reply-To: <121246@nixpkgs.nixlore.dev>
References: <121246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121246/commits/71d9291742854c460c379153995402fa0d7ba374
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sure that the polkit policies for pcsclite are correcly loaded.
---
 nixos/modules/services/hardware/pcscd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
index 59c12ee12ca5..4fc1e351f503 100644
--- a/nixos/modules/services/hardware/pcscd.nix
+++ b/nixos/modules/services/hardware/pcscd.nix
@@ -50,6 +50,7 @@ in
 
     environment.etc."reader.conf".source = cfgFile;
 
+    environment.systemPackages = [ pkgs.pcsclite ];
     systemd.packages = [ (getBin pkgs.pcsclite) ];
 
     systemd.sockets.pcscd.wantedBy = [ "sockets.target" ];
