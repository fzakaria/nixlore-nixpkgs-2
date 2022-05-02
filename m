From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-cryptsetup is broken when used with tpm2
Date: Mon, 02 May 2022 10:27:02 +0000
Message-ID: <167994.c1114704089@nixpkgs.nixlore.dev>
In-Reply-To: <167994@nixpkgs.nixlore.dev>
References: <167994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167994#issuecomment-1114704089
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the aforementioned patch + this patch, the test succeeds:
```patch
diff --git a/nixos/tests/systemd-cryptenroll.nix b/nixos/tests/systemd-cryptenroll.nix
index 055ae7d1681..2204d7e1bc4 100644
--- a/nixos/tests/systemd-cryptenroll.nix
+++ b/nixos/tests/systemd-cryptenroll.nix
@@ -1,11 +1,17 @@
-import ./make-test-python.nix ({ pkgs, ... }: {
+import ./make-test-python.nix ({ pkgs, ... }: let
+
+  cryptsetup = pkgs.cryptsetup.overrideAttrs (oA: {
+    patches = oA.patches ++ [ ../../pkgs/os-specific/linux/cryptsetup/relative-token-path.patch ];
+  });
+
+in {
   name = "systemd-cryptenroll";
   meta = with pkgs.lib.maintainers; {
     maintainers = [ ymatsiuk ];
   };
 
   nodes.machine = { pkgs, lib, ... }: {
-    environment.systemPackages = [ pkgs.cryptsetup ];
+    environment.systemPackages = [ cryptsetup ];
     virtualisation = {
       emptyDiskImages = [ 512 ];
       qemu.options = [
@@ -14,6 +20,22 @@ import ./make-test-python.nix ({ pkgs, ... }: {
         "-device tpm-tis,tpmdev=tpm0"
       ];
     };
+
+    systemd.package = (pkgs.systemd.overrideAttrs (oA: {
+      nativeBuildInputs = oA.nativeBuildInputs ++ [
+        pkgs.makeBinaryWrapper
+      ];
+      postFixup = ''
+        ${oA.postFixup or ""}
+
+        for f in lib/systemd/systemd-cryptsetup bin/systemd-cryptenroll; do
+          wrapProgram $out/$f --prefix LD_LIBRARY_PATH : ${placeholder "out"}/lib/cryptsetup
+        done
+      '';
+    })).override {
+      inherit cryptsetup;
+    };
   };
 
   testScript = ''
@@ -37,7 +59,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
         # Enroll new LUKS key and bind it to Secure Boot state
         # For more details on PASSWORD variable, check the following issue:
         # https://github.com/systemd/systemd/issues/20955
-        machine.succeed("PASSWORD=lukspass systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=7 /dev/vdb")
+        machine.succeed("PASSWORD=lukspass SYSTEMD_LOG_LEVEL=debug SYSTEMD_LOG_LOCATION=1 LD_DEBUG=files systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=7 /dev/vdb")
         # Add LUKS partition to /etc/crypttab to test auto unlock
         machine.succeed("echo 'luks /dev/vdb - tpm2-device=auto' >> /etc/crypttab")
         machine.shutdown()
```
