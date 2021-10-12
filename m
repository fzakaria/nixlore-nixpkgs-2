From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add qemuOvmfPackage option
Date: Tue, 12 Oct 2021 15:01:55 +0000
Message-ID: <141115.rc727229477@nixpkgs.nixlore.dev>
In-Reply-To: <141115.rc727127908@nixpkgs.nixlore.dev>
References: <141115@nixpkgs.nixlore.dev> <141115.rc727127908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141115#discussion_r727229477
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -161,6 +171,10 @@ in {
>          assertion = config.security.polkit.enable;
>          message = "The libvirtd module currently requires Polkit to be enabled ('security.polkit.enable = true').";
>        }
> +      {
> +        assertion = builtins.elem "fd" cfg.qemuOvmfPackage.outputs;
> +        message = "The option 'virtualisation.libvirtd.qemuOvmfPackage' needs a package that have a 'fd' output.";

Fixed and rebased.
