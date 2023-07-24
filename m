From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Mon, 24 Jul 2023 22:41:21 +0000
Message-ID: <245250.rc1272828318@nixpkgs.nixlore.dev>
In-Reply-To: <245250.rc1272820735@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev> <245250.rc1272820735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#discussion_r1272828318
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/gpt.nix b/nixos/modules/image/gpt.nix
> @@ -0,0 +1,199 @@
> [...]
> +          for all available options.
> +        '';
> +      };
> +    };
> +  };
> +in
> +{
> +  options.image = {

I mean, if we do have other ways to build images, you will have to accommodate for them.
So except if you are ready to accept complicated discussions to compromise on the structure of this module, I don't think it's a good idea to have a global `image` module.

It would make more sense for me to have `systemd.repartImage.xyz`, it makes it clear this is a repart-based abstraction. The leaky abstraction is necessary because you have `repartConfig` in the whole thing.

Probably, we could have a `image.backend = "repart";` and `image.*` which have sensible options for general purpose and a proper abstraction, but I feel like it's premature?
