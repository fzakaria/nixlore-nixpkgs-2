From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-group: Add 'homeMode' option.
Date: Sun, 10 Apr 2022 19:31:27 +0000
Message-ID: <168168.rc846831243@nixpkgs.nixlore.dev>
In-Reply-To: <168168.patch.311aa6d05d57@nixpkgs.nixlore.dev>
References: <168168@nixpkgs.nixlore.dev> <168168.patch.311aa6d05d57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168168#discussion_r846831243
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -139,6 +139,12 @@ let
>          description = "The user's home directory.";
>        };
>  
> +      homeMode = mkOption {
> +        type = types.int;
> +        default = 448;
> +        description = "The user's home directory mode in numeric format. See chmod(1). Note that chmod's standard octets syntax has to be converted to base 10.  For example the octal number 700 has to be specified as 448.";

Just a suggestion. But for convenience, wouldnt it be nice to be able to also specify the mode in octal for easy debugging? Perhaps another option could be made which takes the mode as a string and autofills this one. (again, just a suggestion)
