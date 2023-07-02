From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 13:04:58 +0000
Message-ID: <240982.rc1249513550@nixpkgs.nixlore.dev>
In-Reply-To: <240982.rc1249391260@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.rc1249391260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1249513550
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jool.nix b/nixos/modules/services/networking/jool.nix
> @@ -0,0 +1,222 @@
> [...]
> +    instance = "default";
> +    framework = "netfilter";
> +    global.pool6 = "64:ff9b::/96";
> +  };
> +  defaultSiit = {
> +    instance = "default";
> +    framework = "netfilter";
> +  };

it does make sense. if you declare these as a submodule instead of an attrset you can save the `mkDefaultAttrs` dance that is always a bit hard to explain to new people, and as @mweinelt mentioned you already have the freeform type you'd need for the submodule as `configFormat.type`. please do change it, it greatly improves locality of defaults and explainability of how defaults are applied
