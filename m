From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/pam: use structured settings for PAM configuration
Date: Sat, 28 Nov 2020 23:27:07 +0000
Message-ID: <105098.rc532118632@nixpkgs.nixlore.dev>
In-Reply-To: <105098.rc532106763@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev> <105098.rc532106763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098#discussion_r532118632
X-GitHub-Login: kwohlfahrt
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

> Let's not do backend stuff like this, users getting to this level of configuration already know about this or will find out from the manpage like I did.

I disagree pretty strongly with this take, because accidentally adding an argument with spaces doesn't result in an error, it results in a silently different configuration (with that argument treated as multiple separate arguments). You clearly have been configuring PAM modules, and weren't aware of the need to escape spaces. If you had added an argument that contained spaces, it would have silently been accepted but then treated as multiple separate arguments, which could have resulted in an insecure configuration.

I'm also unable to think of a situation in which case us doing the escaping would cause trouble, apart from perhaps double-escaping. But I think people are more likely to read the nix option docs, where we can note that we do this.
