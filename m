From: "klDen" <klDen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slack: 'utillinux' has been renamed to/replaced by 'util-linux'
Date: Sun, 25 Sep 2022 07:45:57 +0000
Message-ID: <192859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192859
X-GitHub-Login: klDen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After updating nix flake inputs, rebuilding with [Slack package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/networking/instant-messengers/slack/default.nix#L81) returns the following error:
```console
error: 'utillinux' has been renamed to/replaced by 'util-linux'`.
```
Commenting out the package rebuilds successfully.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix flake update`;
2. Run `nixos-rebuild switch --use-remote-sudo --flake .`;
3. Output `error: 'utillinux' has been renamed to/replaced by 'util-linux'``.

### Expected behavior
`nixos-rebuild switch --use-remote-sudo --flake .` succeeds with Slack package.

### Notify maintainers

The error may got introduced after this [commit](https://github.com/NixOS/nixpkgs/commit/d06207386df9a53fe01f8a30130dfc9a839fc8fc). cc @mweinelt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 23 paths will be fetched (50.57 MiB download, 233.17 MiB unpacked):
  /nix/store/00smfa1qz4xh6f00msjzm15mwmh933ja-ncurses-6.2
  /nix/store/3y54pb0q84jwlhrc05wavqfi3k8b9n48-linux-headers-5.12
  /nix/store/5cgdzkwpan1kk19pi3mnnls24x6lfr6r-gnumake-4.3
  /nix/store/7lkzid5yncibabddzaw4sj13n342jz1s-gnugrep-3.6
  /nix/store/7sjz9m88abiqqg9h6cvk7cg0va9p0ylv-binutils-wrapper-2.35.1
  /nix/store/b27wld0aqcdspznhxwgmr6cs67kg9lk3-gawk-5.1.0
  /nix/store/b3l5zq2nkhfpqrr0lil06dhqyjf5jz38-gnused-4.8
  /nix/store/bmxafbqrlvcwpcwd21irmirid4rkpank-stdenv-linux
  /nix/store/bq095znl868pg40844laf50fv701s9k2-glibc-2.33-47-dev
  /nix/store/cm62la3ys8443di6qahvz4l6i9cwr6q8-ed-1.17
  /nix/store/f67dl43kggvml0mnrdcasqh0fw2lx5xr-findutils-4.7.0
  /nix/store/fh9f7pr9kxfwvs8lm4479lvhrkzmmkdw-binutils-2.35.1
  /nix/store/hicfsj7pp72fc96vp1mqjb0qjzf8fiik-patchelf-0.12
  /nix/store/i3kchbfby0bjxfv0lpi4ymcp387ssnj3-pcre-8.44
  /nix/store/ibnw01kxpkh11pfydrd9dkvkxdzs4m9l-patch-2.7.6
  /nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0
  /nix/store/mbahsiqqj61wjyh2yyzflxpf35hdpjbz-diffutils-3.7
  /nix/store/n86swrzs7fpv2cdl5f2916cym5502v1m-expand-response-params
  /nix/store/q65l6lvzgbrv64p5iib8jvpj5zc2mans-gcc-wrapper-10.3.0
  /nix/store/rnc84231nf3nd3kx62hpjmpms2130g7r-readline-7.0p5
  /nix/store/yfgh5ar7pbmn1v8n61sksq410kr8p3rw-bash-interactive-4.4-p23
  /nix/store/yj1ynwa7dr25fljf5z18rvks7xjxvpbh-glibc-2.33-47-bin
  /nix/store/ylks3nky68amq2hxf52a12azhm0i4l1b-nix-info
copying path '/nix/store/b27wld0aqcdspznhxwgmr6cs67kg9lk3-gawk-5.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mbahsiqqj61wjyh2yyzflxpf35hdpjbz-diffutils-3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/cm62la3ys8443di6qahvz4l6i9cwr6q8-ed-1.17' from 'https://cache.nixos.org'...
copying path '/nix/store/n86swrzs7fpv2cdl5f2916cym5502v1m-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/f67dl43kggvml0mnrdcasqh0fw2lx5xr-findutils-4.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5cgdzkwpan1kk19pi3mnnls24x6lfr6r-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/b3l5zq2nkhfpqrr0lil06dhqyjf5jz38-gnused-4.8' from 'https://cache.nixos.org'...
copying path '/nix/store/3y54pb0q84jwlhrc05wavqfi3k8b9n48-linux-headers-5.12' from 'https://cache.nixos.org'...
copying path '/nix/store/00smfa1qz4xh6f00msjzm15mwmh933ja-ncurses-6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/hicfsj7pp72fc96vp1mqjb0qjzf8fiik-patchelf-0.12' from 'https://cache.nixos.org'...
copying path '/nix/store/yj1ynwa7dr25fljf5z18rvks7xjxvpbh-glibc-2.33-47-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/i3kchbfby0bjxfv0lpi4ymcp387ssnj3-pcre-8.44' from 'https://cache.nixos.org'...
copying path '/nix/store/fh9f7pr9kxfwvs8lm4479lvhrkzmmkdw-binutils-2.35.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ibnw01kxpkh11pfydrd9dkvkxdzs4m9l-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/7lkzid5yncibabddzaw4sj13n342jz1s-gnugrep-3.6' from 'https://cache.nixos.org'...
copying path '/nix/store/ylks3nky68amq2hxf52a12azhm0i4l1b-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/rnc84231nf3nd3kx62hpjmpms2130g7r-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/bq095znl868pg40844laf50fv701s9k2-glibc-2.33-47-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yfgh5ar7pbmn1v8n61sksq410kr8p3rw-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/lmwjr2fq2w875qn1in6wmzfirxkwjbnx-gcc-10.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/7sjz9m88abiqqg9h6cvk7cg0va9p0ylv-binutils-wrapper-2.35.1' from 'https://cache.nixos.org'...
copying path '/nix/store/q65l6lvzgbrv64p5iib8jvpj5zc2mans-gcc-wrapper-10.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bmxafbqrlvcwpcwd21irmirid4rkpank-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.67, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-21.11pre304061.dd14e5d78e9, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192859
