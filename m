From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: auto-multiple-choice seems broken
Date: Mon, 06 Feb 2023 12:06:29 +0000
Message-ID: <214724.c1418976724@nixpkgs.nixlore.dev>
In-Reply-To: <214724@nixpkgs.nixlore.dev>
References: <214724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214724#issuecomment-1418976724
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, it exists :

```
remy@typhoon ~> ls -alh /nix/store/xwx2q2052rg2nnpppwy60h2jg6y2181x-auto-multiple-choice-1.5.2/lib/perl/AMC-gui.pl
-r-xr-xr-x 1 root root 4,4K  1 janv.  1970 /nix/store/xwx2q2052rg2nnpppwy60h2jg6y2181x-auto-multiple-choice-1.5.2/lib/perl/AMC-gui.pl
remy@typhoon ~> nix-shell --pure -p auto-multiple-choice

[nix-shell:~]$ echo $PATH
/nix/store/k2b87dvmz4mbs3d29z9fy18ja874q4nf-bash-interactive-5.1-p16/bin:/nix/store/qfzkrv19az50ypgrsgv6ywr3pdw4rm5y-patchelf-0.15.0/bin:/nix/store/a12yx0i0xh7i39bahq13jhmfplmn69ar-gcc-wrapper-11.3.0/bin:/nix/store/s652h8znmysdbxcmwlzzcwrj6bb1xyln-gcc-11.3.0/bin:/nix/store/gfsg0n19r8q8v69kwwjvx4m2y77vi7i8-glibc-2.35-224-bin/bin:/nix/store/ngw3m00r391w31n13q4m2x06amx4mqri-coreutils-9.1/bin:/nix/store/fxg62wi3vym2fd2d5ligiwhhd03prprs-binutils-wrapper-2.39/bin:/nix/store/pnajkjw1fz03z1x27ski1qbx9n3hd4df-binutils-2.39/bin:/nix/store/xwx2q2052rg2nnpppwy60h2jg6y2181x-auto-multiple-choice-1.5.2/bin:/nix/store/ngw3m00r391w31n13q4m2x06amx4mqri-coreutils-9.1/bin:/nix/store/vmm828xyvm8pjwjbx33n7z9r45vv1lk3-findutils-4.9.0/bin:/nix/store/hql6cj43x8rb0zdqmyriwavmlw5168hd-diffutils-3.8/bin:/nix/store/scmjiz80b1hh521k06z4fgbkl6r5k84p-gnused-4.8/bin:/nix/store/njz77ksdp38vy6wyb9bq70dzfjxm5im0-gnugrep-3.7/bin:/nix/store/pndr3yb60iqx4igydv2irxi6s6y8rbvb-gawk-5.1.1/bin:/nix/store/y92har9bzzdb54b5scxx258cid5z56f8-gnutar-1.34/bin:/nix/store/88k0f4k4hb13mjqm1xc0sysjysrrw813-gzip-1.12/bin:/nix/store/86zmbdb5acrmf7z0r2vgpy78rw9c0bsi-bzip2-1.0.8-bin/bin:/nix/store/0vxy2dmivgnng1f7c38q80ypkyl6zn65-gnumake-4.3/bin:/nix/store/wim4mqpn8lxhhr10p2kd070hyj152lil-bash-5.1-p16/bin:/nix/store/frq5sgb0gi61zmapdvd6121jz03jnd6m-patch-2.7.6/bin:/nix/store/bi6ryx26yxzhwq5z8qgvkd68qijjrcaz-xz-5.2.7-bin/bin:/nix/store/plangzrapffqqbrb7qrbvk905mdfagl5-file-5.43/bin

[nix-shell:~]$ auto-multiple-choice
Unknown action gui at /nix/store/xwx2q2052rg2nnpppwy60h2jg6y2181x-auto-multiple-choice-1.5.2/bin/.auto-multiple-choice-wrapped line 88.

[nix-shell:~]$
```

After switching with the system version, I get the same error.
After updating the channels (`sudo nix-channel --update`) and rebuilding (` sudo nixos-rebuild --upgrade switch`) I still get the same error.

```
remy@typhoon ~> auto-multiple-choice
Unknown action gui at /nix/store/m6sfsl5bb9lnl6cyajgjxgd87acaflgq-auto-multiple-choice-1.5.2/bin/.auto-multiple-choice-wrapped line 88.
```
