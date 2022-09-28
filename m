From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdsitelive: init at 0.20.0
Date: Wed, 28 Sep 2022 19:45:54 +0000
Message-ID: <191231.rc982799613@nixpkgs.nixlore.dev>
In-Reply-To: <191231.r1124268534@nixpkgs.nixlore.dev>
References: <191231@nixpkgs.nixlore.dev> <191231.r1124268534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191231#discussion_r982799613
X-GitHub-Login: SuperSandro2000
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

```suggestion
    let toJsonSec' = {}: v: with builtins;
```
args is always empty
