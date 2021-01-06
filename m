From: "Ctem" <c@ctem.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/chrony: add option to change state directory
Date: Wed, 06 Jan 2021 11:34:47 +0000
Message-ID: <108578.patch.2aec205bd2bb@nixpkgs.nixlore.dev>
In-Reply-To: <108578@nixpkgs.nixlore.dev>
References: <108578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108578/commits/2aec205bd2bb23d0b1230e7639d9ff4134a2f656
X-GitHub-Login: ctem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ntp/chrony.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index 42dbc5c5612b..d568a7aed88d 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -5,7 +5,7 @@ with lib;
 let
   cfg = config.services.chrony;
 
-  stateDir = "/var/lib/chrony";
+  stateDir = cfg.directory;
   driftFile = "${stateDir}/chrony.drift";
   keyFile = "${stateDir}/chrony.keys";
 
@@ -82,6 +82,12 @@ in
         '';
       };
 
+      directory = mkOption {
+        type = types.str;
+        default = "/var/lib/chrony";
+        description = "Directory where chrony state is stored.";
+      };
+
       extraConfig = mkOption {
         type = types.lines;
         default = "";
