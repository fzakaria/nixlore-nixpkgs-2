From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dotd: add option to emulate behavior of .d folders
Date: Sun, 30 Oct 2022 12:56:12 +0000
Message-ID: <198317.rc1008849808@nixpkgs.nixlore.dev>
In-Reply-To: <198317.rc1008580241@nixpkgs.nixlore.dev>
References: <198317@nixpkgs.nixlore.dev> <198317.rc1008580241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198317#discussion_r1008849808
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/dotd.nix b/nixos/modules/config/dotd.nix
> @@ -0,0 +1,59 @@
> [...]
> +      });
> +    };
> +  };
> +  config.systemd = mkMerge (let
> +        keys = builtins.attrNames cfg;
> +      in builtins.map (key: let
> +        item = cfg.${key};
> +        normalizedKey = builtins.replaceStrings ["/"] ["_"] key;

It's in utils, but I found the function
