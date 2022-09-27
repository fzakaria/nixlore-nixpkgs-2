From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/default.nix: add efiArch suffixes
Date: Tue, 27 Sep 2022 14:29:23 +0000
Message-ID: <193175.rc981323718@nixpkgs.nixlore.dev>
In-Reply-To: <193175.patch.f7a8a365bf22@nixpkgs.nixlore.dev>
References: <193175@nixpkgs.nixlore.dev> <193175.patch.f7a8a365bf22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193175#discussion_r981323718
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -53,6 +53,8 @@ let
>        image = "/boot/${config.system.boot.loader.kernelFile}";
>        initrd = "/boot/initrd";
>      };
> +
> +  targetArch = (config.boot.loader.grub.forcei686 ? "ia32") or stdenv.hostPlatform.efiArch;

I'm not sure this does what you think it does?  The `?` operator tests for the presence of the name of the right hand side in an attribute set on the left-hand side — e.g. `{ foo = 1; } ? foo` is `true`.

I'd expect to see something like:

```suggestion
  targetArch =
    if config.boot.loader.grub.forcei686 then
      "ia32"
    else
      stdenv.hostPlatform.efiArch;

```
