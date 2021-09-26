From: "dbusan" <dbusan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnuradio 3.8 installation not detecting other installed gr-packages
Date: Sun, 26 Sep 2021 00:03:57 +0000
Message-ID: <139334.c927200668@nixpkgs.nixlore.dev>
In-Reply-To: <139334@nixpkgs.nixlore.dev>
References: <139334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139334#issuecomment-927200668
X-GitHub-Login: dbusan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin Thanks for that.

@doronbehar in my WSL2 Ubuntu 20.04 installation, after installing the **nix-unstable-installer** and using
```
nix profile install --impure --expr 'with (import <nixpkgs>{}); gnuradio3_8.override { extraPackages = [ gnuradio3_8.pkgs.limesdr ]; }'
```
to install gnuradio3_8 with limesdr, this is Block paths output when running gnuradio:
```@console
Block paths:
        /nix/store/bp671ncfjpkclrcqchkhfy6s9hdb73f3-gr-limesdr-3.0.1/share/gnuradio/grc/blocks
        /nix/store/r5imq1hzdcvw19i31234xv01ncsa94nf-gnuradio-3.8.3.1/share/gnuradio/grc/blocks
```
So this is working as expected, as far as I understand.

Trying ```nix-env -f<nixpkgs> -E 'gnuradio3_8.override { extraPackages = [ gnuradio3_8.pkgs.limesdr ]; }'``` command on my Ubuntu 20.04 VM (which does not have the nix-unstable-installer), with NIX_PATH export outputs the same error.
```@console
dbusan@ubuntu:~$ env | grep NIX_PATH
NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz
dbusan@ubuntu:~$ nix-env --version
nix-env (Nix) 2.3.15
dbusan@ubuntu:~$ nix-env -f<nixpkgs> -E 'gnuradio3_8.override { extraPackages = [ gnuradio3_8.pkgs.limesdr ]; }'
bash: nixpkgs: No such file or directory```
