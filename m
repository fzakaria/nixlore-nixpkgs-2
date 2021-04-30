From: "Thibault Polge" <thibault@thb.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcsclite: Set confdir to /etc/reader.conf.d (fix #121088)
Date: Fri, 30 Apr 2021 08:42:07 +0000
Message-ID: <121247.patch.7460ef9c33eb@nixpkgs.nixlore.dev>
In-Reply-To: <121247@nixpkgs.nixlore.dev>
References: <121247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121247/commits/7460ef9c33ebae0de084a2cd14e2a78436194fb2
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6d23cfd56bbecfd27f230705b709575ba9d66c26, which
solved #121088 by hardcoding the configuration file path into the
binary call. Instead, it sets the --enable-confdir build option which
was the root cause of the issue.  Please see the comment in
default.nix for more details about this option.
---
 nixos/modules/services/hardware/pcscd.nix | 10 ----------
 pkgs/tools/security/pcsclite/default.nix  |  7 ++++++-
 2 files changed, 6 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
index 59c12ee12ca5..54b6693f85a0 100644
--- a/nixos/modules/services/hardware/pcscd.nix
+++ b/nixos/modules/services/hardware/pcscd.nix
@@ -57,16 +57,6 @@ in
     systemd.services.pcscd = {
       environment.PCSCLITE_HP_DROPDIR = pluginEnv;
       restartTriggers = [ "/etc/reader.conf" ];
-
-      # If the cfgFile is empty and not specified (in which case the default
-      # /etc/reader.conf is assumed), pcscd will happily start going through the
-      # entire confdir (/etc in our case) looking for a config file and try to
-      # parse everything it finds. Doesn't take a lot of imagination to see how
-      # well that works. It really shouldn't do that to begin with, but to work
-      # around it, we force the path to the cfgFile.
-      #
-      # https://github.com/NixOS/nixpkgs/issues/121088
-      serviceConfig.ExecStart = [ "" "${getBin pkgs.pcsclite}/bin/pcscd -f -x -c ${cfgFile}" ];
     };
   };
 }
diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
index 71bd13c4a729..772bb0f32b1e 100644
--- a/pkgs/tools/security/pcsclite/default.nix
+++ b/pkgs/tools/security/pcsclite/default.nix
@@ -30,7 +30,12 @@ stdenv.mkDerivation rec {
   '';
 
   configureFlags = [
-    "--enable-confdir=/etc"
+    # Despite what `./configure --help` says, the value below is not
+    # the default, because the default is located under $sysconfdir,
+    # which in turn is under $prefix, effectively putting the confdir
+    # in the Nix store.  We obviously don't want this, since non-NixOS
+    # users may want to put things in that directory.
+    "--enable-confdir=/etc/reader.conf.d"
     # The OS should care on preparing the drivers into this location
     "--enable-usbdropdir=/var/lib/pcsc/drivers"
   ]
