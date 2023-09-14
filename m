From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 14 Sep 2023 13:17:10 +0000
Message-ID: <255086.rc1325937932@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1325920356@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1325920356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1325937932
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

Yeah `mkForce` works (see the test case). The priority is currently only used when merging, so only if the same package is set multiple times with the same module-level priority.

We could try to remove it, but it would take a bit more effort to re-encode the current meta priorities as module-system priorities.

Also, the meta priority is independent of NixOS and its modules, it also affects people installing stuff with nix-env or nix profile, so I'm not sure that we can remove this without affecting other usages of nixpkgs.
