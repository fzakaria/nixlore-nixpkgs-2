From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/system/boot/luksroot.nix: fallback on invalid keyfile
Date: Thu, 26 Jan 2023 09:13:12 +0000
Message-ID: <179836.rc1087583949@nixpkgs.nixlore.dev>
In-Reply-To: <179836.rc1087032929@nixpkgs.nixlore.dev>
References: <179836@nixpkgs.nixlore.dev> <179836.rc1087032929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179836#discussion_r1087583949
X-GitHub-Login: Cynerd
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

No, because that closes the conditional section for `dev.keyFile != null`. The `open_normally` should always contain at least that ask for password.

The open using key either succeeds and thus `return 0` or it fallbacks to `do_open_passphase`. When there is no key it either dies or echoes a message and again goes for `do_open_passphase`. Either way it asks for password as a fallback. That is why I took the `do_open_passphase` outside of the `${}`.

The primary change here is that there was a path when `keyFile` was set and there was a file (but possibly invalid) the open would just simply fail. With this every fail (except when `fallbackToPassword` is set) results in `do_open_passphase`  and thus is no longer in condition.

The suggested change would result in ask for passhpase happening only when `keyFile` is set but we should ask for it especially when `keyFile` is not set and of course as a fallback when open using key file fails.
