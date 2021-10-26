From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.hibernate: Shut down the machine when finished
Date: Tue, 26 Oct 2021 20:53:44 +0000
Message-ID: <143048.c952317009@nixpkgs.nixlore.dev>
In-Reply-To: <143048@nixpkgs.nixlore.dev>
References: <143048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143048#issuecomment-952317009
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I'm also implementing this right now and I chose to let the test driver know about the VM:
```diff
diff --git a/nixos/tests/hibernate.nix b/nixos/tests/hibernate.nix
index ae506c8542f..9114af55c8a 100644
--- a/nixos/tests/hibernate.nix
+++ b/nixos/tests/hibernate.nix
@@ -68,7 +68,7 @@ in makeTest {
   testScript =
     ''
       def create_named_machine(name):
-          return create_machine(
+          machine = create_machine(
               {
                   "qemuFlags": "-cpu max ${
                     if system == "x86_64-linux" then "-m 1024"
@@ -78,6 +78,8 @@ in makeTest {
                   "name": name,
               }
           )
+          driver.machines += [machine]
+          return machine


       # Install NixOS
@@ -93,7 +95,7 @@ in makeTest {
           "mkswap /dev/vda1 -L swap",
           # Install onto /mnt
           "nix-store --load-db < ${pkgs.closureInfo {rootPaths = [installedSystem];}}/registration",
-          "nixos-install --root /mnt --system ${installedSystem} --no-root-passwd",
+          "nixos-install --root /mnt --system ${installedSystem} --no-root-passwd --no-channel-copy >&2",
       )
       machine.shutdown()
```
Both ways work, we just need to merge one ;) And since yours is already PR'ed, I'll not PR mine
