From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Breaking change from 21.05 to 21.11: filesystem topology requirements
Date: Wed, 29 Dec 2021 19:49:51 +0000
Message-ID: <152615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152615
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am running NixOS on a Digital Ocean droplet, which used nixos-in-place to turn a Debian machine into a NixOS machine. DO requires that the root of the filesystem still be a "normal" Debian distro, since it injects files in there for things like configuring network interfaces. To work around this, nixos-in-place installs NixOS to `/nixos` and then creates a bind mount on boot such that `/` becomes `/nixos`. This has worked for 5 years and 21.11 breaks it.

Note, this breakage was not noted in the release notes for 21.11. It may be unintentional.

### Steps To Reproduce
This is the config which nixos-in-place creates:
```nix
{ config, pkgs, ... }:
{
  boot.kernelParams = ["boot.shell_on_fail"];
  boot.loader.grub.device = "/dev/vda";
  boot.loader.grub.storePath = "/nixos/nix/store";
  boot.initrd.supportedFilesystems = [ "ext4" ];
  boot.initrd.postDeviceCommands = ''
    mkdir -p /mnt-root/old-root ;
    mount -t ext4 /dev/vda1 /mnt-root/old-root ;
  '';
  fileSystems = {
    "/" = {
      device = "/old-root/nixos";
      fsType = "none";
      "options" = [ "bind" ];
    };
    "/old-root" = {
      device = "/dev/vda1";
      fsType = "ext4";
    };
  };
  
  ## Digital Ocean networking setup; manage interfaces manually
  networking.useDHCP = false;

  systemd.services.setup-network = {
    wantedBy = [ "multi-user.target" ];
    after = [ "network-pre.target" ];
    path = [ pkgs.gawk pkgs.iproute pkgs.openresolv ];
    serviceConfig = {
      ExecStart = "${pkgs.bash}/bin/bash /etc/nixos-in-place/setup-network";
    };
  };
}
```
When I try to upgrade to 21.11, I see this:
```bash
[root@nixums:/etc/nixos]# nix-channel --add https://nixos.org/channels/nixos-21.11-small nixos
[root@nixums:/etc/nixos]# nixos-rebuild switch --upgrade
...
building Nix...
building the system configuration...
error: 
Failed assertions:
- The ‘fileSystems’ option can't be topologically sorted: mountpoint dependency path / -> /old-root loops to /
```
#### Depends
Note that I've found a recent change to add a `depends` attribute: https://github.com/NixOS/nixpkgs/pull/86967
I've tried adding that to the `/` mount, like so:
```nix
  fileSystems = {
    "/" = {
      device = "/old-root/nixos";
      fsType = "none";
      "options" = [ "bind" ];
      depends = [ "/old-root" ];
    };
    "/old-root" = {
      device = "/dev/vda1";
      fsType = "ext4";
    };
  };
```
It had no effect.

### Expected behavior
I would expect this behavior to remain as it has for all previous versions.

### Notify maintainers

Hard to say. The blame on this error shows it, and the surrounding code, is quite old: https://github.com/NixOS/nixpkgs/blame/0699530f08290f34c532beedd66046825d9756fa/nixos/modules/tasks/filesystems.nix#L230
Perhaps @dotlambda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[root@nixums:/etc/nixos]# nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (49.20 MiB download, 227.57 MiB unpacked):
  /nix/store/12z1nc5fmif2z7wian28n55j61acbmny-glibc-2.33-59-dev
  /nix/store/1mhhdzc1x7z8xm0jqmgi0fisc9ibx9q8-bash-interactive-5.1-p8-info
  /nix/store/2ah5bynj7yb45vzqlga3dhvpi1lrawg4-glibc-2.33-59-bin
  /nix/store/79zvzq15mga6bgk5phnmw0fd2pnpim9v-bash-interactive-5.1-p8
  /nix/store/dzlbars3xgx3jh2hkldwavy0crkg328h-readline-8.1p0
  /nix/store/fh3cdchz3x43znd5sahi2fy0fz3pwqj9-expand-response-params
  /nix/store/gd7ihraqqpginv5cmhgk347nfn2iiqkj-bash-interactive-5.1-p8-dev
  /nix/store/gkzmfpb04ddb7phzj8g9sl6saxzprssg-gcc-wrapper-10.3.0
  /nix/store/jjv2lgwg9a5wg88xaa195fa47r6skfiz-ncurses-6.2
  /nix/store/k8qjik2a44ljdx48lmin2byz77ssrngk-stdenv-linux
  /nix/store/kb6iwp7acy1wibygx7phvpd24z2nqn03-bash-interactive-5.1-p8-man
  /nix/store/mrqrvina0lfgrvdzfyri7sw9vxy6pyms-gcc-10.3.0
  /nix/store/qypk3gzaf4p5bhzmyzjmlycs8v2sdw2h-nix-info
  /nix/store/rbqplhv2s539liymkvm3zbjj9lvgzpd5-binutils-2.35.2
  /nix/store/vafyy0lx82py8403bvkaki34i5bpin2n-linux-headers-5.14
  /nix/store/xa3xdjy1pifx8nwcxd75jmsx9n6jch97-bash-interactive-5.1-p8-doc
  /nix/store/z3fj7lv606mcdllhg0q7d98lpgc7b21z-binutils-wrapper-2.35.2
copying path '/nix/store/xa3xdjy1pifx8nwcxd75jmsx9n6jch97-bash-interactive-5.1-p8-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/1mhhdzc1x7z8xm0jqmgi0fisc9ibx9q8-bash-interactive-5.1-p8-info' from 'https://cache.nixos.org'...
copying path '/nix/store/kb6iwp7acy1wibygx7phvpd24z2nqn03-bash-interactive-5.1-p8-man' from 'https://cache.nixos.org'...
copying path '/nix/store/rbqplhv2s539liymkvm3zbjj9lvgzpd5-binutils-2.35.2' from 'https://cache.nixos.org'...
copying path '/nix/store/fh3cdchz3x43znd5sahi2fy0fz3pwqj9-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/2ah5bynj7yb45vzqlga3dhvpi1lrawg4-glibc-2.33-59-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/vafyy0lx82py8403bvkaki34i5bpin2n-linux-headers-5.14' from 'https://cache.nixos.org'...
copying path '/nix/store/jjv2lgwg9a5wg88xaa195fa47r6skfiz-ncurses-6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/12z1nc5fmif2z7wian28n55j61acbmny-glibc-2.33-59-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qypk3gzaf4p5bhzmyzjmlycs8v2sdw2h-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/z3fj7lv606mcdllhg0q7d98lpgc7b21z-binutils-wrapper-2.35.2' from 'https://cache.nixos.org'...
copying path '/nix/store/mrqrvina0lfgrvdzfyri7sw9vxy6pyms-gcc-10.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/dzlbars3xgx3jh2hkldwavy0crkg328h-readline-8.1p0' from 'https://cache.nixos.org'...
copying path '/nix/store/gkzmfpb04ddb7phzj8g9sl6saxzprssg-gcc-wrapper-10.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/79zvzq15mga6bgk5phnmw0fd2pnpim9v-bash-interactive-5.1-p8' from 'https://cache.nixos.org'...
copying path '/nix/store/k8qjik2a44ljdx48lmin2byz77ssrngk-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/gd7ihraqqpginv5cmhgk347nfn2iiqkj-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.87, NixOS, 21.05.4666.7bca80140fc (Okapi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.334917.e101dc111ac, unstable-21.11pre295280.fa0326ce523"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152615
