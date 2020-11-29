From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/pam: use structured settings for PAM configuration
Date: Sun, 29 Nov 2020 16:29:18 +0000
Message-ID: <105098.rc532232900@nixpkgs.nixlore.dev>
In-Reply-To: <105098.rc532106814@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev> <105098.rc532106814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098#discussion_r532232900
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -369,233 +409,272 @@ let
> [...]
> -    };
> -
> -in
> -
> -{
> +  makePAMService = name: service: let
> +    argumentToString = value: if hasInfix " " value then "[${escape [ "]" ] value}]" else value;
> +    controlToString = value:

See
https://github.com/NixOS/nixpkgs/pull/105319/files#diff-b08ed0eadd5d6b3a3da3a911d502ff1de42cc47bc4bd0c296576a247fd4ac96fR25-R27
and
https://github.com/NixOS/nixpkgs/pull/105319/files#diff-b08ed0eadd5d6b3a3da3a911d502ff1de42cc47bc4bd0c296576a247fd4ac96fR38
