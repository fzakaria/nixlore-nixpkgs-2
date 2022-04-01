From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: module options to modify entry classes
Date: Fri, 01 Apr 2022 04:08:47 +0000
Message-ID: <161272.c1085398434@nixpkgs.nixlore.dev>
In-Reply-To: <161272@nixpkgs.nixlore.dev>
References: <161272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161272#issuecomment-1085398434
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But I also feel confident about the change. Attaching generated `grub.cfg`s (both of which boot) and their diff
```diff
87c87
< menuentry "NixOS - Default" --unrestricted {
---
> menuentry "NixOS - Default" --class nixos --unrestricted {
89c89
<   linux ($drive1)//kernels/kkmv1av4dzyfidj47ippcphgqwggs3v9-linux-5.15.32-bzImage init=/nix/store/zq1jgw211ljfgqn1n7qcjx3hyihkf92r-nixos-system-mamba-22.05.20220331.fe9906c/init loglevel=4 audit=1
---
>   linux ($drive1)//kernels/kkmv1av4dzyfidj47ippcphgqwggs3v9-linux-5.15.32-bzImage init=/nix/store/j62bn1vw1hif09p25amryb02shv8lf3b-nixos-system-mamba-22.05.20220331.9dddd48/init loglevel=4 audit=1
101,108c101,102
< submenu "NixOS - All configurations" {
< menuentry "NixOS - Configuration 167 (2022-04-01 - 22.05.20220331.fe9906c)"  {
< search --set=drive1 --fs-uuid 66DE-7C3C
<   linux ($drive1)//kernels/kkmv1av4dzyfidj47ippcphgqwggs3v9-linux-5.15.32-bzImage init=/nix/store/zq1jgw211ljfgqn1n7qcjx3hyihkf92r-nixos-system-mamba-22.05.20220331.fe9906c/init loglevel=4 audit=1
<   initrd ($drive1)//kernels/6x22pi0qdmknzway6yn07wxm64djcpd8-initrd-linux-5.15.32-initrd
< }
< 
< menuentry "NixOS - Configuration 166 (2022-03-31 - 22.05.20220331.9dddd48)"  {
---
> submenu "NixOS - All configurations" --class submenu {
> menuentry "NixOS - Configuration 166 (2022-03-31 - 22.05.20220331.9dddd48)" --class nixos {
114c108
< menuentry "NixOS - Configuration 165 (2022-03-29 - 22.05.20220314.73ad5f9)"  {
---
> menuentry "NixOS - Configuration 165 (2022-03-29 - 22.05.20220314.73ad5f9)" --class nixos {
120c114
< menuentry "NixOS - Configuration 164 (2022-03-25 - 22.05.20220314.73ad5f9)"  {
---
> menuentry "NixOS - Configuration 164 (2022-03-25 - 22.05.20220314.73ad5f9)" --class nixos {
126c120
< menuentry "NixOS - Configuration 163 (2022-03-25 - 22.05.20220314.73ad5f9)"  {
---
> menuentry "NixOS - Configuration 163 (2022-03-25 - 22.05.20220314.73ad5f9)" --class nixos {
129a124,129
> }
> 
> menuentry "NixOS - Configuration 162 (2022-03-24 - 22.05.20220314.73ad5f9)" --class nixos {
> search --set=drive1 --fs-uuid 66DE-7C3C
>   linux ($drive1)//kernels/js5d1xvaj3rwf319bqp18w8n9mmi9vqj-linux-5.15.28-bzImage init=/nix/store/l7s0y9q1ylb88m1a0k7n0yhc6wg9l0hp-nixos-system-mamba-22.05.20220314.73ad5f9/init loglevel=4 audit=1
>   initrd ($drive1)//kernels/mcmgx6ys61bhy7i1hxb6dry4dkw9mawv-initrd-linux-5.15.28-initrd
```
comparing 9dddd48 (new) with fe9906c (parent/ old)

[grub.cfg.new.txt](https://github.com/NixOS/nixpkgs/files/8394615/grub.cfg.new.txt)
[grub.cfg.old.txt](https://github.com/NixOS/nixpkgs/files/8394616/grub.cfg.old.txt)
