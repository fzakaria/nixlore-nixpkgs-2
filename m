From: "turlando" <turlando@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03 -> 20.09 regression: unable to deploy new (20.09) configuration due to initrd secrets of previous (20.03) configuration
Date: Fri, 27 Jan 2023 18:06:06 +0000
Message-ID: <101462.c1406898159@nixpkgs.nixlore.dev>
In-Reply-To: <101462@nixpkgs.nixlore.dev>
References: <101462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101462#issuecomment-1406898159
X-GitHub-Login: turlando
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am affected by this bug and it is still showing up in 22.11.

I performed a fresh install of NixOS 22.11, storing my initrd ssh keys in some path, then changing such path in a second moment. The `cannot stat '<path to old ssh key>': No such file or directory` error showed up while rebuilding. As suggested I manually removed the append-initrd-secrets files from the store and garbage collected multiple times until convergence. I have now updated the configuration again (if I didn't break the configuration the initrd ssh keys path shouldn't have changed, although I can't really guarantee it) and I'm facing this error:
```
% nixos-rebuild -I nixos-config=configuration.nix switch
building Nix...
building the system configuration...
these 8 derivations will be built:
  /nix/store/58w0gz6qq6mb4nx4jknvi9zvd1fayf0c-sshd.conf-validated.drv
  /nix/store/d1yjd3l14wjp2k8mqk5rcccz5iw6ja9k-unit-console-getty.service-disabled.drv
  /nix/store/7h06dmgk5gwwka9s8nswaxgndl1b3sf6-unit-script-sshd-pre-start.drv
  /nix/store/kvkndba0631diicv146fw34mxjkcv608-unit-sshd.service.drv
  /nix/store/63996nv84fijajgrq4m0khlcq8vxinac-system-units.drv
  /nix/store/6fnhmydnwlkf9cj58cs4vawpl3kc2rav-etc.drv
  /nix/store/rhdi87zhxq27pbnpbqgcdq88nkhb69gf-stage-2-init.sh.drv
  /nix/store/sc7q6qym66d6xdkcrqxyhfzpggnxmhfr-nixos-system-antigone-22.11.1777.cdead16a444.drv
these 5 paths will be fetched (0.70 MiB download, 9.48 MiB unpacked):
  /nix/store/0vxy2dmivgnng1f7c38q80ypkyl6zn65-gnumake-4.3
  /nix/store/6ys7v7zc0qdlnpzgj23dp8arlp90zb6q-stdenv-linux
  /nix/store/mmp8l7hxb36b9a349mpnvdblmbw552l1-lndir-1.0.3
  /nix/store/plangzrapffqqbrb7qrbvk905mdfagl5-file-5.43
  /nix/store/qfzkrv19az50ypgrsgv6ywr3pdw4rm5y-patchelf-0.15.0
error: opening file '/nix/store/l8pv1csxnsfpczj3h7azh2h5fp2jhrwa-append-initrd-secrets.drv': No such file or directory
```
`/nix/store/l8pv1csxnsfpczj3h7azh2h5fp2jhrwa-append-initrd-secrets.drv` is indeed one of the files I previously removed.

I think I will just reinstall.

Let me know if I can do something to track down this bug. It is very annoying.
