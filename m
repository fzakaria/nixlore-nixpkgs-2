From: "nitinkmr333" <nitinkmr333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox: Using the GPU inside the container with `--nvidia` does not work
Date: Tue, 06 May 2025 02:49:43 +0000
Message-ID: <241316.c2853128699@nixpkgs.nixlore.dev>
In-Reply-To: <241316@nixpkgs.nixlore.dev>
References: <241316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241316#issuecomment-2853128699
X-GitHub-Login: nitinkmr333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BeatScherrer 
It looks like it does not work for all containers. I was able to get it to work for debian/ubuntu but not archlinux or opensuse tumbleweed containers.

archlinux-
```
❯ distrobox create --name arch --image archlinux:latest --additional-flags "--device=nvidia.com/gpu=all"
Creating 'arch' using image archlinux:latest        [ OK ]
Distrobox 'arch' successfully created.
To enter, run:

distrobox enter arch

❯ distrobox enter arch
 Error: could not start entrypoint.
+ stat /run/host/etc/shadow
stat: symbol lookup error: /nix/store/p9kdj55g5l39nbrxpjyz5wc1m0s7rzsx-glibc-2.40-66/lib/libc.so.6: undefined symbol: __nptl_change_stack_perm, version GLIBC_PRIVATE
+ '[' -f /run/host/etc/locale.conf ']'
+ '[' -f /run/host/etc/default/locale ']'
+ '[' -z '' ']'
+ HOST_LOCALE=en_US.UTF-8
+ HOST_LOCALE_ENCODING=UTF-8
+ HOST_LOCALE_LANG=en_US
+ '[' -n '' ']'
+ printf 'distrobox: Installing basic packages...\n'
distrobox: Installing basic packages...
++ basename zsh
basename: symbol lookup error: /nix/store/p9kdj55g5l39nbrxpjyz5wc1m0s7rzsx-glibc-2.40-66/lib/libc.so.6: undefined symbol: __nptl_change_stack_perm, version GLIBC_PRIVATE
+ shell_pkg=
+ '[' 127 -ne 0 ']'
+ printf 'Error: An error occurred\n'
Error: An error occurred
```
(same error on opensuse tumbleweed container)
