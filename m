From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add qemuOvmfPackage option
Date: Sat, 09 Oct 2021 15:47:55 +0000
Message-ID: <141115.rc725503094@nixpkgs.nixlore.dev>
In-Reply-To: <141115.patch.55803f77a372@nixpkgs.nixlore.dev>
References: <141115@nixpkgs.nixlore.dev> <141115.patch.55803f77a372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141115#discussion_r725503094
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -109,6 +109,16 @@ in {
> [...]
> +      type = types.package;
> +      default = pkgs.OVMF;
> +      defaultText = literalExpression "pkgs.OVMF";
> +      example = literalExpression "pkgs.OVMF-secureBoot";
> +      description = ''
> +        OVMF package to use.
> +      '';
> +    };

At first I tried to modify the `qemuOvmf` to be a submodule with `qemuOvmf.enable` and `qemuOvmf.package` options. However, in this case `(mkRenamedOptionModule [ "virtualisation" "libvirt" "qemuOvmf" ] [ "virtualisation" "libvirt" "qemuOvmf" "enable" ])` resulted in a infinity recursion error (because I can't refer the same option that I am renaming it seems).

So I decided to create a separate option for now, however I am open for better solutions.
