From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: allow overriding disabled packages
Date: Thu, 02 Feb 2023 18:02:35 +0000
Message-ID: <214189.c1414151023@nixpkgs.nixlore.dev>
In-Reply-To: <214189@nixpkgs.nixlore.dev>
References: <214189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214189#issuecomment-1414151023
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change seems to break check-meta's assumption about `meta.maintainers` always being a list, if it exists.
```
❯ nom-build nixos/release-small.nix -A nixos.channel --builders "" --
this derivation will be built:
  /nix/store/4fk109xw0wc7ixq54lxqx32kdydh2gmm-nixos-channel-23.05pre56789.gfedcba.drv
nixos-channel-23.05pre56789.gfedcba> building '/nix/store/4fk109xw0wc7ixq54lxqx32kdydh2gmm-nixos-channel-23.05pre56789.gfedcba.drv'
nixos-channel-23.05pre56789.gfedcba> unpacking sources
nixos-channel-23.05pre56789.gfedcba> unpacking source archive /nix/store/fvxp5ajf4wknmf8xr4r4ab54zsq2xgn5-source
nixos-channel-23.05pre56789.gfedcba> source root is source
nixos-channel-23.05pre56789.gfedcba> patching sources
nixos-channel-23.05pre56789.gfedcba> autoconfPhase
nixos-channel-23.05pre56789.gfedcba> No bootstrap, bootstrap.sh, configure.in or configure.ac. Assuming this is not an GNU Autotools package.
nixos-channel-23.05pre56789.gfedcba> configuring
nixos-channel-23.05pre56789.gfedcba> no configure script, doing nothing
nixos-channel-23.05pre56789.gfedcba> post-installation fixup
nixos-channel-23.05pre56789.gfedcba> shrinking RPATHs of ELF executables and libraries in /nix/store/9sds42y37hy2nmn5rmc82ipdkfbyc4qm-nixos-channel-23.05pre56789.gfedcba
nixos-channel-23.05pre56789.gfedcba> checking for references to /build/ in /nix/store/9sds42y37hy2nmn5rmc82ipdkfbyc4qm-nixos-channel-23.05pre56789.gfedcba...
nixos-channel-23.05pre56789.gfedcba> patching script interpreter paths in /nix/store/9sds42y37hy2nmn5rmc82ipdkfbyc4qm-nixos-channel-23.05pre56789.gfedcba
nixos-channel-23.05pre56789.gfedcba> distPhase
nixos-channel-23.05pre56789.gfedcba> error: value is a set while a list was expected
nixos-channel-23.05pre56789.gfedcba> 
nixos-channel-23.05pre56789.gfedcba>        at /build/nixos-23.05pre56789.gfedcba/pkgs/stdenv/generic/check-meta.nix:56:34:
nixos-channel-23.05pre56789.gfedcba> 
nixos-channel-23.05pre56789.gfedcba>            55|   hasNoMaintainers = attrs:
nixos-channel-23.05pre56789.gfedcba>            56|     attrs ? meta.maintainers && (lib.length attrs.meta.maintainers) == 0;
nixos-channel-23.05pre56789.gfedcba>              |                                  ^
nixos-channel-23.05pre56789.gfedcba>            57|
nixos-channel-23.05pre56789.gfedcba> (use '--show-trace' to show detailed location information)
nixos-channel-23.05pre56789.gfedcba> build times:
nixos-channel-23.05pre56789.gfedcba> user time for the shell             0m0.000s
nixos-channel-23.05pre56789.gfedcba> system time for the shell           0m0.000s
nixos-channel-23.05pre56789.gfedcba> user time for all child processes   0m0.000s
nixos-channel-23.05pre56789.gfedcba> system time for all child processes 0m0.000s
error: builder for '/nix/store/4fk109xw0wc7ixq54lxqx32kdydh2gmm-nixos-channel-23.05pre56789.gfedcba.drv' failed with exit code 1;
```
```
d608fbb9f61f91d018e2a778df21373f0f340186 is the first bad commit
commit d608fbb9f61f91d018e2a778df21373f0f340186
Author: Alyssa Ross <hi@alyssa.is>
Date:   Thu Feb 2 14:13:53 2023 +0000

    buildPython*: allow overriding disabled packages
    
    Previously:
    
            nix-repl> python3.pkgs.WSME
            error: WSME-0.11.0 not supported for interpreter python3.10
    
            nix-repl> python3.pkgs.WSME.overridePythonAttrs (_: { disabled = false; })
            error: WSME-0.11.0 not supported for interpreter python3.10
    
    Now:
    
            nix-repl> python3.pkgs.WSME
            error: WSME-0.11.0 not supported for interpreter python3.10
            «derivation
    
            nix-repl> python3.pkgs.WSME.overridePythonAttrs (_: { disabled = false; })
            «derivation /nix/store/cxkiwdfm146zvl573s2hahlbjd1wfrrp-python3.10-WSME-0.11.0.drv»

 .../development/interpreters/python/mk-python-derivation.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)
```
