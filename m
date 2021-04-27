From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssm-agent: use the fixed lsb-release instead of workarounds
Date: Tue, 27 Apr 2021 21:27:08 +0000
Message-ID: <120938.patch.c11392c071a0@nixpkgs.nixlore.dev>
In-Reply-To: <120938@nixpkgs.nixlore.dev>
References: <120938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120938/commits/c11392c071a027bede5af20a775dec0d0d722b90
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ssm-agent.nix      | 14 +-------------
 .../networking/cluster/ssm-agent/default.nix   | 18 ++----------------
 2 files changed, 3 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/services/misc/ssm-agent.nix b/nixos/modules/services/misc/ssm-agent.nix
index e50b07e0b862..7e94330fcb33 100644
--- a/nixos/modules/services/misc/ssm-agent.nix
+++ b/nixos/modules/services/misc/ssm-agent.nix
@@ -3,18 +3,6 @@
 with lib;
 let
   cfg = config.services.ssm-agent;
-
-  # The SSM agent doesn't pay attention to our /etc/os-release yet, and the lsb-release tool
-  # in nixpkgs doesn't seem to work properly on NixOS, so let's just fake the two fields SSM
-  # looks for. See https://github.com/aws/amazon-ssm-agent/issues/38 for upstream fix.
-  fake-lsb-release = pkgs.writeScriptBin "lsb_release" ''
-    #!${pkgs.runtimeShell}
-
-    case "$1" in
-      -i) echo "nixos";;
-      -r) echo "${config.system.nixos.version}";;
-    esac
-  '';
 in {
   options.services.ssm-agent = {
     enable = mkEnableOption "AWS SSM agent";
@@ -33,7 +21,7 @@ in {
       after    = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
 
-      path = [ fake-lsb-release pkgs.coreutils ];
+      path = [ pkgs.coreutils pkgs.lsb-release ];
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/amazon-ssm-agent";
         KillMode = "process";
diff --git a/pkgs/applications/networking/cluster/ssm-agent/default.nix b/pkgs/applications/networking/cluster/ssm-agent/default.nix
index 3aa583f3ae39..85785e1cbbb9 100644
--- a/pkgs/applications/networking/cluster/ssm-agent/default.nix
+++ b/pkgs/applications/networking/cluster/ssm-agent/default.nix
@@ -1,29 +1,15 @@
 { lib
-, writeShellScriptBin
 , buildGoPackage
 , makeWrapper
 , fetchFromGitHub
 , coreutils
+, lsb-release
 , nettools
 , dmidecode
 , util-linux
 , bashInteractive
 }:
 
-let
-  # Tests use lsb_release, so we mock it (the SSM agent used to not
-  # read from our /etc/os-release file, but now it does) because in
-  # reality, it won't (shouldn't) be used when active on a system with
-  # /etc/os-release. If it is, we fake the only two fields it cares about.
-  fake-lsb-release = writeShellScriptBin "lsb_release" ''
-    . /etc/os-release || true
-
-    case "$1" in
-      -i) echo "''${NAME:-unknown}";;
-      -r) echo "''${VERSION:-unknown}";;
-    esac
-  '';
-in
 buildGoPackage rec {
   pname = "amazon-ssm-agent";
   version = "3.0.755.0";
@@ -55,7 +41,7 @@ buildGoPackage rec {
     substituteInPlace agent/platform/platform_unix.go \
         --replace "/usr/bin/uname" "${coreutils}/bin/uname" \
         --replace '"/bin", "hostname"' '"${nettools}/bin/hostname"' \
-        --replace '"lsb_release"' '"${fake-lsb-release}/bin/lsb_release"'
+        --replace '"lsb_release"' '"${lsb-release}/bin/lsb_release"'
 
     substituteInPlace agent/managedInstances/fingerprint/hardwareInfo_unix.go \
         --replace /usr/sbin/dmidecode ${dmidecode}/bin/dmidecode
