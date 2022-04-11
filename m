From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-group: Add 'homeMode' option.
Date: Mon, 11 Apr 2022 13:44:23 +0000
Message-ID: <168168.rc847344383@nixpkgs.nixlore.dev>
In-Reply-To: <168168.rc846831243@nixpkgs.nixlore.dev>
References: <168168@nixpkgs.nixlore.dev> <168168.rc846831243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168168#discussion_r847344383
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

I believe leaving it as an octal string is good enough for now (once it suits your needs). Also, as you said, we should set the mode rather than just modifying it.

Perhaps ,eventually, it would be useful to have the ability to specify `g+r`. But  we could add that ability later on since it would just expand the set of values which the option could take.
