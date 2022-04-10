From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/users-group: Add 'homeMode' option.
Date: Sun, 10 Apr 2022 23:28:18 +0000
Message-ID: <168168.rc846864013@nixpkgs.nixlore.dev>
In-Reply-To: <168168.rc846831243@nixpkgs.nixlore.dev>
References: <168168@nixpkgs.nixlore.dev> <168168.rc846831243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168168#discussion_r846864013
X-GitHub-Login: justinas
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

:+1: , a string with some validation might cause less confusion than using decimal, which is unusual for file permissions.

`security.wrappers` pretty much uses "anything chmod can take" - either alphabetical description, or octal (as a string).

https://github.com/NixOS/nixpkgs/blob/715dc137b08213aabbbe0965b78ab938e5d8d3b7/nixos/modules/security/wrappers/default.nix#L12-L20
