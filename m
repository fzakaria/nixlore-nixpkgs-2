From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/system/boot/luksroot.nix: fallback on invalid keyfile
Date: Wed, 25 Jan 2023 18:36:07 +0000
Message-ID: <179836.rc1087032929@nixpkgs.nixlore.dev>
In-Reply-To: <179836.patch.eeaad36f792f@nixpkgs.nixlore.dev>
References: <179836@nixpkgs.nixlore.dev> <179836.patch.eeaad36f792f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179836#discussion_r1087032929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -206,19 +206,18 @@ let
> [...]
> -            echo " - failing back to interactive password prompt"
> -            do_open_passphrase
>          fi
> -        '' else ''
> -        do_open_passphrase
> +        echo " - failing back to interactive password prompt"
>          ''}
> +        do_open_passphrase

```suggestion
        do_open_passphrase
        ''}
```
Shouldn't this be like this?
