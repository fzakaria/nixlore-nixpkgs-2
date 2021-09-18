From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5Packages.ksysguard: remove if !allowAliases
Date: Sat, 18 Sep 2021 14:32:18 +0000
Message-ID: <138395.rc711598120@nixpkgs.nixlore.dev>
In-Reply-To: <138395.patch.2a4d13f8da47@nixpkgs.nixlore.dev>
References: <138395@nixpkgs.nixlore.dev> <138395.patch.2a4d13f8da47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138395#discussion_r711598120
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

I'm confused about this: won't this cause an error to be thrown when `allowAliases = true`?
