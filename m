From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/pam: use structured settings for PAM configuration
Date: Sat, 28 Nov 2020 21:07:59 +0000
Message-ID: <105098.rc532106895@nixpkgs.nixlore.dev>
In-Reply-To: <105098.patch.4ad359662c4e@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev> <105098.patch.4ad359662c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098#discussion_r532106895
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -369,233 +409,272 @@ let
> [...]
> +    text = concatStringsSep "\n" (flatten (mapAttrsToList (type: map (entryToString type)) service.entries));
> +  };
> +in {
>  
> -  imports = [
> -    (mkRenamedOptionModule [ "security" "pam" "enableU2F" ] [ "security" "pam" "u2f" "enable" ])
> -  ];
> +  imports = [(mkRenamedOptionModule [ "security" "pam" "enableU2F" ] [ "security" "pam" "u2f" "enable" ])];

I think we can remove this for 21.03 (or 21.05!), people have had long enough to change it, and if we're changing the whole external interface, it isn't that relevant anymore
