From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Sat, 05 Nov 2022 16:48:33 +0000
Message-ID: <199363.rc1014661546@nixpkgs.nixlore.dev>
In-Reply-To: <199363.rc1014652293@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.rc1014652293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1014661546
X-GitHub-Login: pennae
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

ah, yeah. presumably the necessary module isn't imported in the docs build :/ a shorter prefix should also work though, eg `config.${options.virtualisation}.host.pkgs.qemu_vm`, but if not let's just keep it as is for now
