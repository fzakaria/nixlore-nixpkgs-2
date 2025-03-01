From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: generate BLS entries
Date: Sat, 01 Mar 2025 05:15:18 +0000
Message-ID: <95901.rc1976306081@nixpkgs.nixlore.dev>
In-Reply-To: <95901.patch.435a72e46910@nixpkgs.nixlore.dev>
References: <95901@nixpkgs.nixlore.dev> <95901.patch.435a72e46910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95901#discussion_r1976306081
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -50,6 +50,10 @@ let
>      then realGrub.override { efiSupport = cfg.efiSupport; }
>      else null;
>  
> +  bootPath = if cfg.mirroredBoots != [ ]
> +    then (builtins.head cfg.mirroredBoots).path
> +    else "/boot";

This part confused me for several reasons. I thought there was an error here, but after looking closer, I see there isn't. But I do still have some nitpicks about what confused me.

- There is an assertion that mirroredBoots cannot be empty, so I don't think we need to account for that case with a bogus value.
- I think there should be a comment explaining why just any of the mirroredBoots is acceptable.
- We shouldn't reuse the same `bootPath` variable name that is already used nearby in this module
