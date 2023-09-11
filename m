From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/azure: add contents module option
Date: Mon, 11 Sep 2023 08:33:40 +0000
Message-ID: <244364.rc1321185516@nixpkgs.nixlore.dev>
In-Reply-To: <244364.patch.76bbb0642c89@nixpkgs.nixlore.dev>
References: <244364@nixpkgs.nixlore.dev> <244364.patch.76bbb0642c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244364#discussion_r1321185516
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
> @@ -16,6 +16,13 @@ in
>          Size of disk image. Unit is MB.
>        '';
>      };
> +    virtualisation.azureImage.contents = mkOption {
> +      type = with types; listOf attrs;
> +      default = [ ];
> +      description = lib.mdDoc ''
> +        Extra contents to add to the image.

I'm not sure what that's supposed to mean. By contents do you mean store closures? Maybe it's not the optimal term that's entirely clear to fairly new users, but if that's what you mean it would be at least unambiguous:

```suggestion
        Extra store closures to add to the image.
```
