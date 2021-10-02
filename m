From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5Packages.ksysguard: remove if !allowAliases
Date: Sat, 02 Oct 2021 19:54:19 +0000
Message-ID: <138395.rc720721864@nixpkgs.nixlore.dev>
In-Reply-To: <138395.rc711598120@nixpkgs.nixlore.dev>
References: <138395@nixpkgs.nixlore.dev> <138395.rc711598120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138395#discussion_r720721864
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/default.nix b/pkgs/desktops/plasma-5/default.nix
> @@ -164,6 +162,8 @@ let
>          parachute = callPackage ./3rdparty/kwin/scripts/parachute.nix { };
>        };
>  
> +    } // lib.optionalAttrs (config.allowAliases or true) {
> +      ksysguard = throw "ksysguard has been replaced with plasma-systemmonitor";

That the name "allow" means "throw an error" is worse than useless, but that's not your fault. :frowning:
