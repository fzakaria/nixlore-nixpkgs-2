From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When booting old generation, nix-env --list-generations has wrong "current"
Date: Thu, 17 Mar 2022 01:03:58 +0000
Message-ID: <163936.c1069797072@nixpkgs.nixlore.dev>
In-Reply-To: <163936@nixpkgs.nixlore.dev>
References: <163936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163936#issuecomment-1069797072
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out a way to determine what generation the currently booted system is:

```console
root@nixos-unstable /n/v/n/profiles# cat /proc/cmdline | sed -n 's/^.*init=\(.*\)\/init.*$/\1/p'
/nix/store/6iqqyxb1chbf2hqbsw3sbnhmxxicx16d-nixos-system-nixos-unstable-22.05pre359917.fcd48a5a069
root@nixos-unstable /n/v/n/profiles# ls -al /nix/var/nix/profiles/
total 36
drwxr-xr-x 3 root root 4096 Mar 17 00:53 .
drwxr-xr-x 8 root root 4096 Mar 17 00:53 ..
drwxr-xr-x 3 root root 4096 Jul 10  2021 per-user
lrwxrwxrwx 1 root root   13 Mar 13 00:35 system -> system-6-link
lrwxrwxrwx 1 root root   94 Jul 10  2021 system-1-link -> /nix/store/fq0d6h4j380g6m049cxp2ki6spgh1322-nixos-system-nixos-unstable-21.05.1076.bad3ccd099e
lrwxrwxrwx 1 root root   94 Jul 10  2021 system-2-link -> /nix/store/z22vc6qvrqh46fz0ky01x6pypzh3cb2l-nixos-system-nixos-unstable-21.05.1076.bad3ccd099e
lrwxrwxrwx 1 root root   98 Jul 10  2021 system-3-link -> /nix/store/57ai804sjmp8977gpx0qsz0n14i30401-nixos-system-nixos-unstable-21.11pre301044.87807e64a5e
lrwxrwxrwx 1 root root   98 Jul 11  2021 system-4-link -> /nix/store/iraz98ycws0l1sn3i7c5ni1pmf8i5qy5-nixos-system-nixos-unstable-21.11pre301044.87807e64a5e
lrwxrwxrwx 1 root root   98 Mar 12 23:46 system-5-link -> /nix/store/72dnba12ankjcazbafpc82lyr6a0vwb9-nixos-system-nixos-unstable-22.05pre359917.fcd48a5a069
lrwxrwxrwx 1 root root   98 Mar 13 00:33 system-6-link -> /nix/store/6iqqyxb1chbf2hqbsw3sbnhmxxicx16d-nixos-system-nixos-unstable-22.05pre359917.fcd48a5a069
```

Here we can match the `init=` portion of the kernel args with `system-6-link`.
