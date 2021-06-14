From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some nixos/virtualiation have incomplete definitions (no ./boot)
Date: Mon, 14 Jun 2021 03:19:10 +0000
Message-ID: <126805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126805
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some have `./boot` some don't.
```console
$ virtualisation git:(master) rg fileSystems
azure-common.nix
24:  fileSystems."/".device = "/dev/disk/by-label/nixos";

vmware-image.nix
69:    fileSystems."/" = {
75:    fileSystems."/boot" = {

virtualbox-image.nix
170:    fileSystems = {

google-compute-config.nix
13:  fileSystems."/" = {

openstack-config.nix
21:    fileSystems."/" = {

brightbox-image.nix
93:  fileSystems."/".label = "nixos";

amazon-image.nix
36:    fileSystems."/" = {
42:    fileSystems."/boot" = mkIf cfg.efi {
71:    # We cannot do this with the ‘fileSystems’ and ‘swapDevices’ options

cloudstack-config.nix
11:    fileSystems."/" = {

hyperv-image.nix
49:    fileSystems."/" = {
55:    fileSystems."/boot" = {

azure-image.nix
34:    fileSystems."/metadata".device = "/dev/sr0";

digital-ocean-config.nix
34:      fileSystems."/" = {

qemu-vm.nix
269:    virtualisation.fileSystems = options.fileSystems;
554:    # * `fileSystems."/boot"` is adjusted to be on device `b`.
672:    # configuration, where the regular value for the `fileSystems'
675:    fileSystems = mkVMOverride (
676:      cfg.fileSystems //
```
---

And some that don't error out with:
```shell
error: builder for '/nix/store/n2fz6mjw0zsyyhc56wh92ragll5pglls-digital-ocean-image.drv' failed with exit code 1;
       last 10 log lines:
       > Failed to check file system type of "/boot": No such file or directory
       > Traceback (most recent call last):
       >   File "/nix/store/dcinhskf1qmj6cqndgc3zgc32jx2nck0-systemd-boot", line 274, in <module>
       >     main()
       >   File "/nix/store/dcinhskf1qmj6cqndgc3zgc32jx2nck0-systemd-boot", line 212, in main
       >     subprocess.check_call(["/nix/store/bmvjq883zj2vxgynl8p47za39lrg0ypi-systemd-247.6/bin/bootctl", "--path=/boot", "install"])
       >   File "/nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/python3.8/subprocess.py", line 364, in check_call
       >     raise CalledProcessError(retcode, cmd)
       > subprocess.CalledProcessError: Command '['/nix/store/bmvjq883zj2vxgynl8p47za39lrg0ypi-systemd-247.6/bin/bootctl', '--path=/boot', 'install']' returned non-zero exit status 1.
       > [    1.748119] reboot: Power down
       For full logs, run 'nix log /nix/store/n2fz6mjw0zsyyhc56wh92ragll5pglls-digital-ocean-image.drv'.
```
/cc @Pacman99 @Lassulus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126805
