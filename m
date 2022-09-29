From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdsitelive: init at 0.20.0
Date: Thu, 29 Sep 2022 16:59:44 +0000
Message-ID: <191231.rc983803335@nixpkgs.nixlore.dev>
In-Reply-To: <191231.rc982799613@nixpkgs.nixlore.dev>
References: <191231@nixpkgs.nixlore.dev> <191231.rc982799613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191231#discussion_r983803335
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/birdsitelive.nix b/nixos/modules/services/networking/birdsitelive.nix
> @@ -0,0 +1,442 @@
> [...]
> +    getSubOptions = prefix: prefix ++ [ "_secret" ];
> +    nestedTypes = {
> +      _secret = types.str;
> +    };
> +  };
> +
> +  toJsonSec =
> +    let toJsonSec' = {}@args: v: with builtins;

Just removing it breaks the code since `args` is used a few lines down. Maybe I am overlooking something, but I don’t see how I could make it work without it.
