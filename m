From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Fri, 15 Sep 2023 09:52:12 +0000
Message-ID: <255086.rc1327071016@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1325920356@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1325920356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1327071016
X-GitHub-Login: r-vdp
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

This morning I realised that the whole priority concept is actually not relevant here. We don't need a new type if we just change the already existing `package` type to use `mergeEqualOption` (I don't see a reason for using `mergeOneOption` there) so that if we assign the same derivation twice, it will not cause a conflict.

The priority concept is only used while building the final environment containing all system packages and is used to resolve conflicts when the same file is present in multiple derivations.
