From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: investigate using jdupes/fdupes to reduce package sizes
Date: Fri, 18 Feb 2022 20:14:13 +0000
Message-ID: <147329.c1045122459@nixpkgs.nixlore.dev>
In-Reply-To: <147329@nixpkgs.nixlore.dev>
References: <147329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147329#issuecomment-1045122459
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean exactly that. The hard links you think you made in those packages, aren’t there.
```console
$ docker run --rm -it nixos/nix
4b004053b6c6:/# nix-env -iA nixpkgs.qogir-icon-theme
installing 'qogir-icon-theme-2020-11-22'
these paths will be fetched (7.78 MiB download, 72.95 MiB unpacked):
  /nix/store/1d9bmlxc924dlfkn1i89rl0zhms5qi5m-qogir-icon-theme-2020-11-22
  /nix/store/gi5gl8w4vylg7l2qgg3pwmnd0dw8hjb4-hicolor-icon-theme-0.17
copying path '/nix/store/gi5gl8w4vylg7l2qgg3pwmnd0dw8hjb4-hicolor-icon-theme-0.17' from 'https://cache.nixos.org'...
copying path '/nix/store/1d9bmlxc924dlfkn1i89rl0zhms5qi5m-qogir-icon-theme-2020-11-22' from 'https://cache.nixos.org'...
building '/nix/store/w9q5p3yilrwccf5f1z8kzrpnq5wmilbb-user-environment.drv'...
created 10 symlinks in user environment
4b004053b6c6:/# find /nix/store/*qogir-icon-theme* -links +2 | wc -l
0
```
The hard links aren’t even there if you force it to build locally.
```console
$ docker run --rm -it nixos/nix
fd9506bac5e5:/# nix-shell '<nixpkgs>' -A qogir-icon-theme --run true
…
fd9506bac5e5:/# nix-build --option substitute false '<nixpkgs>' -A qogir-icon-theme
these derivations will be built:
  /nix/store/5fbm7jzi6sz66c4d0zvhr5gy367z9m5d-qogir-icon-theme-2020-11-22.drv
building '/nix/store/5fbm7jzi6sz66c4d0zvhr5gy367z9m5d-qogir-icon-theme-2020-11-22.drv'...
unpacking sources
…
checking for references to /tmp/nix-build-qogir-icon-theme-2020-11-22.drv-0/ in /nix/store/1d9bmlxc924dlfkn1i89rl0zhms5qi5m-qogir-icon-theme-2020-11-22...
/nix/store/1d9bmlxc924dlfkn1i89rl0zhms5qi5m-qogir-icon-theme-2020-11-22
fd9506bac5e5:/# find /nix/store/*qogir-icon-theme* -links +2 | wc -l
0
```
You can of course ask Nix to optimize its store, which will create some hard links. Perhaps you’ve enabled the option to do this automatically (`nix.settings.auto-optimise-store`). But that’s not the default and has nothing to do with what’s actually in the package.
```console
fd9506bac5e5:/# nix-store --optimize
75.26 MiB freed by hard-linking 96414 files
fd9506bac5e5:/# find /nix/store/*qogir-icon-theme* -links +2 | wc -l
85045
```
The NAR archive format that Nix uses to serialize all outputs does not support hard links. You can see this in [Eelco’s thesis, figure 5.2](https://edolstra.github.io/pubs/phd-thesis.pdf#page=101): the only things that can be serialized are regular files (executable or not), symlinks, and directories. Each file you think is hard linked is simply stored multiple times in full. Nix will download the multiple copies and extract the multiple copies; only then, and only if store optimization is enabled, can it notice the duplicates and make hard links.
