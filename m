From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Allow to build and run VMs on Darwin
Date: Sun, 17 Jul 2022 15:31:05 +0000
Message-ID: <180222.rc922850479@nixpkgs.nixlore.dev>
In-Reply-To: <180222.rc913768922@nixpkgs.nixlore.dev>
References: <180222@nixpkgs.nixlore.dev> <180222.rc913768922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180222#discussion_r922850479
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -558,10 +560,22 @@ in
>        };
>  
>      virtualisation.qemu = {
> +      pkgs = mkOption {

Apologies if the first two parts of my reply are redundant (because you seem to agree) but some things should be clarified.

> I didn't mean that `targetPlatform` would be used for stdenv configuration. As you correctly stated, this would make the build result depend on which platform evaluation happens.

I don't think that's what I've stated. Perhaps I should have stressed that the "evaluation platform" is forgotten after instantiation and does not even exist at all in pure mode.

> I didn't mean that `targetPlatform` would be used for stdenv configuration.

Then let's avoid this name. Application of the original `targetPlatform` concept in `stdenv` is confusing enough as it is, so let's not add any ambiguity. A VM is usually not a compiler, and if it is, it is a JIT, so `build`, `host` and `target` are the same. The only thing that isn't the same is the source architecture.

Were you referring to `nixos-rebuild --target-host`? That option has basically nothing to do with `targetPlatform` and should be renamed. It just so happens that _during Nixpkgs bootstrapping_ these terms do line up somewhat, but bootstrapping is abstracted away by Nixpkgs and is not something you should ever have to worry about, unless you're packaging compilers that are part of stdenv.

> That's why I'm suggesting that `nixos-rebuild build-vm` could provide local system to the NixOS configuration in `virtualisation.host.pkgs` or `virtualisation.host.platform.system`, so that the resulting script can run locally on the system that `nixes-rebuild` has been called on.

This is definitely something we should pay attention to. Essentially you're asking for `virtualisation.host` to become impure. This is straightforward in the non-flakes case, and otherwise feasible by making `nixos-rebuild` invoke `extendModules` on the configuration, although I'm not sure if we should.
I don't think we have to implement this functionality for this PR to be useful, so I'd recommend to follow it up later.
