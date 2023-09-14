From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 14 Sep 2023 13:04:20 +0000
Message-ID: <255086.rc1325920356@nixpkgs.nixlore.dev>
In-Reply-To: <255086.patch.ac776d6adc8f@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.patch.ac776d6adc8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1325920356
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -475,6 +475,47 @@ rec {
>            else res;
>      };
>  
> +    # This type is like `package` but it gets merged based on the
> +    # `meta.priority` attribute.
> +    packageByPrio =

How does this interact with `mkForce` and co.? Those should definitely also work.

Actually `meta.priority` is kind of just a mechanism to get around not having a proper override mechanism before. But now that we do with `mkForce` and co., it shouldn't be necessary anymore.

I'd be in favor of ignoring `meta.priority`'s on this level, or even complaining if they're set (for attribute sets), referring people to `mkForce` and co. instead.
