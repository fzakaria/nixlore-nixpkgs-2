From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Ensure certs are always protected
Date: Sun, 16 May 2021 17:20:22 +0000
Message-ID: <121750.rc633115491@nixpkgs.nixlore.dev>
In-Reply-To: <121750.rc633115108@nixpkgs.nixlore.dev>
References: <121750@nixpkgs.nixlore.dev> <121750.rc633115108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121750#discussion_r633115491
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -220,10 +220,12 @@ let
> [...]
> -        chmod 640 *
> -
>          # Group might change between runs, re-apply it
>          chown 'acme:${data.group}' *
> +
> +        # Default permissions make the files unreadable by group + anon
> +        # Need to be readable by group
> +        chmod 640 *

Yes, it does. I have a bit of discussion on it here: https://github.com/NixOS/nixpkgs/issues/121293#issuecomment-830354176 with source links.
