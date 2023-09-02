From: "LotusIodid" <LotusIodid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-mkswap mkswap binary not available
Date: Sat, 02 Sep 2023 19:51:21 +0000
Message-ID: <252991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252991
X-GitHub-Login: LotusIodid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
```
swapDevices =
     [ { device = "/dev/nvme1n1"; options = [ "x-systemd.makefs" ]; }
    ];
```
rebuild and reboot

```
systemctl status systemd-mkswap@dev-nvme1n1.service
× systemd-mkswap@dev-nvme1n1.service - Make Swap on /dev/nvme1n1
     Loaded: loaded (/run/systemd/generator/systemd-mkswap@dev-nvme1n1.service; generated)
     Active: failed (Result: exit-code) since Sat 2023-09-02 21:37:29 CEST; 6min ago
       Docs: man:systemd-mkswap@.service(8)
    Process: 1694 ExecStart=/nix/store/44fn71k12sas1m2xca743qbg994i43mi-systemd-253.5/lib/systemd/systemd-makefs swap /dev/nvme1n1 (code=exited, status=1/FAILURE)
   Main PID: 1694 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 4ms

Sep 02 21:37:29 localhost systemd[1]: Starting Make Swap on /dev/nvme1n1...
Sep 02 21:37:29 localhost systemd-makefs[1694]: mkswap binary not available.
Sep 02 21:37:29 localhost systemd[1]: systemd-mkswap@dev-nvme1n1.service: Main process exited, code=exited, status=1/FAILURE
Sep 02 21:37:29 localhost systemd[1]: systemd-mkswap@dev-nvme1n1.service: Failed with result 'exit-code'.
Sep 02 21:37:29 localhost systemd[1]: Failed to start Make Swap on /dev/nvme1n1.

```


### Expected behavior
`/dev/nvme1n1` to be formated as swap, and enabled.

### Additional context
Image was built with morph, and booted on aws ec2.

### Notify maintainers
@flokli @Kloenk @Mic92 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
nix-shell -p nix-info --run "nix-info -m"
these 5 paths will be fetched (0.72 MiB download, 9.90 MiB unpacked):
  /nix/store/2q1x5hazpr8yf5hh0pj09nmz94sc7q81-file-5.44
  /nix/store/5rbqiz11vagap5fsk3vw8fgznw6vxyrh-patchelf-0.15.0
  /nix/store/91hwyc6c4r474zs56n9idbqj17dlcnna-stdenv-linux
  /nix/store/ik9ibmq0rbznwyj6472lv2ab0c397lhy-gnumake-4.4.1
  /nix/store/lcf37pgp3rgww67v9x2990hbfwx96c1w-gcc-wrapper-12.2.0
copying path '/nix/store/ik9ibmq0rbznwyj6472lv2ab0c397lhy-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2q1x5hazpr8yf5hh0pj09nmz94sc7q81-file-5.44' from 'https://cache.nixos.org'...
copying path '/nix/store/lcf37pgp3rgww67v9x2990hbfwx96c1w-gcc-wrapper-12.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5rbqiz11vagap5fsk3vw8fgznw6vxyrh-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/91hwyc6c4r474zs56n9idbqj17dlcnna-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.05 (Stoat), 23.05.2084.08700de174b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252991
