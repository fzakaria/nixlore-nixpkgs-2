From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-group: Add 'homeMode' option.
Date: Mon, 11 Apr 2022 08:52:48 +0000
Message-ID: <168168.rc847093171@nixpkgs.nixlore.dev>
In-Reply-To: <168168.rc846831243@nixpkgs.nixlore.dev>
References: <168168@nixpkgs.nixlore.dev> <168168.rc846831243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168168#discussion_r847093171
X-GitHub-Login: fedeinthemix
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

I agree that octal is more natural. I opted for `Int` because it's already used for example for`services.transmission.settings.umask` and because the symbolic notation will lead to a non-reproducible result. For example specifying `g+r` doesn't guarantee that the group (and other) write flag is not set.

Should we opt for numeric octal represented as a string?
