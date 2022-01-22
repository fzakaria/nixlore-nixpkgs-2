From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-boot not installing on unstable
Date: Sat, 22 Jan 2022 02:02:17 +0000
Message-ID: <156121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156121
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm not sure if I'm doing something silly, but my `/boot` was full, so I figured I'd empty it out, set `boot.loader.systemd-boot.configurationLimit` and then re-deploy.

However, this didn't go well (I hope the machine doesn't restart!):
```
+ ssh localhost 'echo "/nix/store/4i923igvgj0r29cif8rsgaxn89x9j4h9-nixos-system-jeffhyper-22.05.20220120.bb27110" | env CACHIX_SIGNING_KEY="eIuqcXYgSpe2wktg7fiSHuxo2Cko2lTEgxHxg2bl3YJs2snoV8xEQHht
3gE6MQ3zk2K7xVw91B7gXgrFWxv8jg==" cachix push colemickens'
++ printf '\"%s\" ' sudo nix build --no-link --profile /nix/var/nix/profiles/system /nix/store/4i923igvgj0r29cif8rsgaxn89x9j4h9-nixos-system-jeffhyper-22.05.20220120.bb27110
+ ssh 100.103.91.27 '"sudo" "nix" "build" "--no-link" "--profile" "/nix/var/nix/profiles/system" "/nix/store/4i923igvgj0r29cif8rsgaxn89x9j4h9-nixos-system-jeffhyper-22.05.20220120.bb27110" '
warning: unknown experimental feature 'ca-references'
++ printf '\"%s\" ' sudo nix shell -vv /nix/store/4i923igvgj0r29cif8rsgaxn89x9j4h9-nixos-system-jeffhyper-22.05.20220120.bb27110 -c switch-to-configuration switch
+ ssh 100.103.91.27 '"sudo" "nix" "shell" "-vv" "/nix/store/4i923igvgj0r29cif8rsgaxn89x9j4h9-nixos-system-jeffhyper-22.05.20220120.bb27110" "-c" "switch-to-configuration" "switch" '
All done.
warning: unknown experimental feature 'ca-references'
systemd-boot not installed in ESP.
No default/fallback boot loader installed in ESP.
Failed to open "/boot/EFI/systemd/.#systemd-bootx64.efi354fbb7c5fcf5579" for writing: No such file or directory
Failed to open "/boot/EFI/BOOT/.#BOOTX64.EFI145e91ccf64bc344" for writing: No such file or directory
could not find any previously installed systemd-boot, installing.
Traceback (most recent call last):
  File "/nix/store/f8gnqlqvsp6yhahaf0alkmqb0k4j8igb-systemd-boot", line 305, in <module>
    main()
  File "/nix/store/f8gnqlqvsp6yhahaf0alkmqb0k4j8igb-systemd-boot", line 257, in main
    subprocess.check_call(["/nix/store/cfhpzlarbhfw3scj91dcz5ai04ayfzik-systemd-249.7/bin/bootctl", "--path=/boot", "update"])
  File "/nix/store/dn4fwp0yx6nsa85cr20cwvdmg64xwmcy-python3-3.9.9/lib/python3.9/subprocess.py", line 373, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/cfhpzlarbhfw3scj91dcz5ai04ayfzik-systemd-249.7/bin/bootctl', '--path=/boot', 'update']' returned non-zero exit status 1.

```
So, let's remote in and try to activate the generation with `NIXOS_INSTALL_BOOTLOADER` set:
```
cole@jeffhyper ~
❯ sudo env NIXOS_INSTALL_BOOLOADER=1 "/nix/store/4i923igvgj0r29cif8rsgaxn89x9j4h9-nixos-system-jeffhyper-22.05.20220120.bb27110/bin/switch-to-configuration" switch
systemd-boot not installed in ESP.
No default/fallback boot loader installed in ESP.
could not find any previously installed systemd-boot, installing.
Failed to open "/boot/EFI/systemd/.#systemd-bootx64.efi5089e392206a681c" for writing: No such file or directory
Failed to open "/boot/EFI/BOOT/.#BOOTX64.EFI87290d639679f51f" for writing: No such file or directory
Traceback (most recent call last):
  File "/nix/store/f8gnqlqvsp6yhahaf0alkmqb0k4j8igb-systemd-boot", line 305, in <module>
    main()
  File "/nix/store/f8gnqlqvsp6yhahaf0alkmqb0k4j8igb-systemd-boot", line 257, in main
    subprocess.check_call(["/nix/store/cfhpzlarbhfw3scj91dcz5ai04ayfzik-systemd-249.7/bin/bootctl", "--path=/boot", "update"])
  File "/nix/store/dn4fwp0yx6nsa85cr20cwvdmg64xwmcy-python3-3.9.9/lib/python3.9/subprocess.py", line 373, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/cfhpzlarbhfw3scj91dcz5ai04ayfzik-systemd-249.7/bin/bootctl', '--path=/boot', 'update']' returned non-zero exit status 1.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Use current nixos-unstable:
2. These are my boot settings:
```nix
{ 
#... 
  boot = {
      loader.systemd-boot.enable = true;
      loader.systemd-boot.configurationLimit = 3;
      loader.efi.canTouchEfiVariables = true;
  };
}
```
### Expected behavior
`systemd-boot` to be (re-)installed correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156121
