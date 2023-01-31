From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stash-bin: Init at 0.18.0
Date: Tue, 31 Jan 2023 00:33:25 +0000
Message-ID: <210307.rc1091305505@nixpkgs.nixlore.dev>
In-Reply-To: <210307.patch.b12ca265772f@nixpkgs.nixlore.dev>
References: <210307@nixpkgs.nixlore.dev> <210307.patch.b12ca265772f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210307#discussion_r1091305505
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash-bin.nix b/nixos/modules/services/misc/stash-bin.nix
> @@ -0,0 +1,117 @@
> [...]
> +          };
> +        })
> +        (attrsets.setAttrByPath [ cfg.user "packages" ] ([ cfg.package ] ++ stashPackages))
> +      ];
> +
> +      users.groups = optionalAttrs (cfg.group == "stash") {
> +        stash = { };
> +      };

```suggestion
```
Now that you have `DynamicUser` you can get rid of this.
