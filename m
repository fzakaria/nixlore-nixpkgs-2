From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: make /etc/netgroup by default
Date: Thu, 07 Jan 2021 23:35:05 +0000
Message-ID: <108726.rc553654567@nixpkgs.nixlore.dev>
In-Reply-To: <108726.patch.d1d6403cb502@nixpkgs.nixlore.dev>
References: <108726@nixpkgs.nixlore.dev> <108726.patch.d1d6403cb502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108726#discussion_r553654567
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -193,6 +193,10 @@ in
>            cat ${escapeShellArgs cfg.hostFiles} > $out
>          '';
>  
> +        # /etc/netgroup: Network-wide groups.
> +        netgroup.text = ''

We might want this to be an `mkDefault`, so it's easier to be overridden, if someone actually wants to add something else in there.
