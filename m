From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Fri, 21 May 2021 20:14:48 +0000
Message-ID: <123053.rc637205826@nixpkgs.nixlore.dev>
In-Reply-To: <123053.patch.563ba07543cb@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.patch.563ba07543cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r637205826
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/atop.nix b/nixos/modules/programs/atop.nix
> @@ -12,11 +12,83 @@ in
> [...]
> +          description = ''
> +            Whether to install and enable the netatop kernel module.
> +            Note: this sets the kernel taint flag "O" for loading out-of-tree modules.
> +          '';
> +        };
> +        package = mkOption {
> +          type = types.package;
> +          default = config.boot.kernelPackages.netatop;

`detaultText` attribute missing for a package.

This can lead to breakage in some evals:

```
error: attribute 'netatop' missing, at /nix/store/md569yk7k26jdknlbarfyai4i1lb7kkj-nixexprs.tar.xz/nixos/modules/programs/atop.nix:38:21
```

(The other option here with a package would also need a `defaultText`)

(I don't think we have a linkable discussion or documentation about how `default` values for `types.package` options can cause issues with evaluations, sorry :/)
