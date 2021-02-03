From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu-5.2.0 build on unstable possibly broken.
Date: Wed, 03 Feb 2021 07:41:16 +0000
Message-ID: <111651.c772304587@nixpkgs.nixlore.dev>
In-Reply-To: <111651@nixpkgs.nixlore.dev>
References: <111651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111651#issuecomment-772304587
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @Mic92, now IC !
> But still, how to [apply patches](https://github.com/NixOS/nixpkgs/pull/59990) in this case to nixpkgs ?
>
> Cannot wrap my head around it.
>
> As a workaround for now I am applying (with running - assumes using unmodified [`make test-forward` (examples/vm-forward.nix)](https://github.com/Mic92/nixos-shell/blob/dc5153580077a1d214a895d146f8cbbfbaf8d3e1/Makefile#L12) - nixos-shell do `ssh nixos-shell ls -d /nix/store/*-qemu-5.2.0` to figure path)
>
> ```
> NIX_PATH=nixpkgs=https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.xz NIX_BUILD_TOP=/tmp/remote-build nix-build '<nixpkgs>' -A fortune --argstr system aarch64-linux --option extra-sandbox-paths "/run/binfmt /nix/store/12d5ir0qyw7lcd77ms3pj85j0pqhzpvy-qemu-5.2.0" --option extra-platforms aarch64-linux --builders 'ssh://nixos-shell aarch64-linux' -j0
> ```
```console
$ git clone https://github.com/NixOS/nixpkgs
$ cd nixpkgs
$ git am < some.patch
$ NIX_PATH=nixpkgs=$PWD ...
```
