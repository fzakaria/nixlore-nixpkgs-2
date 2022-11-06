From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Sun, 06 Nov 2022 14:24:06 +0000
Message-ID: <199363.rc1014838625@nixpkgs.nixlore.dev>
In-Reply-To: <199363.rc1014652293@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.rc1014652293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1014838625
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -595,7 +595,8 @@ in
>          mkOption {
>            type = types.package;
>            default = cfg.host.pkgs.qemu_kvm;
> -          example = "pkgs.qemu_test";
> +          defaultText = literalExpression "config.virtualisation.host.pkgs.qemu_vm";

Yeah that doesn't work either because `virtualisation` is not an option.

The other error comes from the fact that we [override](https://github.com/NixOS/nixpkgs/blob/6a36558f5227f728d4fa433ab8ec1b80bebe4f50/nixos/modules/misc/documentation.nix#L43-L45) the `options` argument with the outer `options` so that eager modules have access to all options, but indeed "all" doesn't include the `qemu-vm.nix` module by default.

I looked into doing something like `options = lib.recursiveUpdate allOpts eagerOpts`, where `eagerOpts = scrubbedEval.options`, but this runs into infinite recursion because those are the *`checked`* options. We would need to be able to access the unchecked `options` fixed point, which could be done either by adding `uncheckedOptions = options;` [here](https://github.com/NixOS/nixpkgs/blob/6a36558f5227f728d4fa433ab8ec1b80bebe4f50/lib/modules.nix#L328-L333) or by allowing `specialArgs` to be a function that accepts `options`.

In any case this is way beyond the scope of this PR.
