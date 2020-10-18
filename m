From: "Matt Monroe" <matt.a.monroe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrdc: add option to specify a log file location
Date: Sun, 18 Oct 2020 15:10:43 +0000
Message-ID: <100986.patch.c060c9668ecd@nixpkgs.nixlore.dev>
In-Reply-To: <100986@nixpkgs.nixlore.dev>
References: <100986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100986/commits/c060c9668ecd3cffadea0fd304a9b9e30717badc
X-GitHub-Login: MattAMonroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds the services.xrdc.logFile attribute to specify the location to use
for the service logs
defaults to off (/dev/null) which is the current behavior
---
 nixos/modules/services/networking/xrdp.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
index b7dd1c5d99dd..65cff4cc41f6 100644
--- a/nixos/modules/services/networking/xrdp.nix
+++ b/nixos/modules/services/networking/xrdp.nix
@@ -24,7 +24,7 @@ let
       --replace EnableSyslog=true EnableSyslog=false
 
     substituteInPlace $out/sesman.ini \
-      --replace LogFile=xrdp-sesman.log LogFile=/dev/null \
+      --replace LogFile=xrdp-sesman.log LogFile=${cfg.logFile} \
       --replace EnableSyslog=1 EnableSyslog=0
 
     # Ensure that clipboard works for non-ASCII characters
@@ -91,6 +91,15 @@ in
         '';
       };
 
+      logFile = mkOption {
+        type = types.str;
+        default = "/dev/null";
+        example = "/var/log/xrdp-sesman.log";
+        description = ''
+          location for xrdp to write its logs
+        '';
+      };
+
     };
   };
 
