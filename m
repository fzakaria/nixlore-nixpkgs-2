From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/pam: use structured settings for PAM configuration
Date: Sat, 28 Nov 2020 22:55:27 +0000
Message-ID: <105098.rc532116156@nixpkgs.nixlore.dev>
In-Reply-To: <105098.rc532106763@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev> <105098.rc532106763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098#discussion_r532116156
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -369,233 +409,272 @@ let
> [...]
> -      value.source = pkgs.writeText "${name}.pam" service.text;
> -    };
> -
> -in
> -
> -{
> +  makePAMService = name: service: let
> +    argumentToString = value: if hasInfix " " value then "[${escape [ "]" ] value}]" else value;

I soooo wish I could think of a way to make this more Nixy than a list of strings. For example, if I want to override the umask in the `mkHomeDir` module, I'd have to override the whole list, and I wouldn't be able to do something like `mkHomeDir.args.umask = "0027";` (random value, use at your own risk). Anyone else has a take on this?
