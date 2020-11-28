From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/pam: use structured settings for PAM configuration
Date: Sat, 28 Nov 2020 23:39:53 +0000
Message-ID: <105098.rc532119628@nixpkgs.nixlore.dev>
In-Reply-To: <105098.rc532106814@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev> <105098.rc532106814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098#discussion_r532119628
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

Something like this:
```
      control = mkOption {
        type = controlType;                                                                    
        apply = value: if isString value then value else
                       concatStringsSep " " (mapAttrsToList (n: v: "${n}=${toString v}") value);                      
      };                                                   
      args = mkOption {
        default = [];
        apply = value: concatStringsSep " " (map toString value);
      };
```
EDIT: it didn't work before
