From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makePkgconfigItem: init new function to generate pc files
Date: Thu, 23 Jun 2022 02:02:23 +0000
Message-ID: <178567.rc904452500@nixpkgs.nixlore.dev>
In-Reply-To: <178567.patch.7249b8a2f331@nixpkgs.nixlore.dev>
References: <178567@nixpkgs.nixlore.dev> <178567.patch.7249b8a2f331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178567#discussion_r904452500
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-pkgconfigitem/default.nix b/pkgs/build-support/make-pkgconfigitem/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +assert (builtins.isList requires);
> +assert (builtins.isList requiresPrivate);
> +assert (builtins.isList conflicts);
> +
> +let
> +  # only 'out' has to be changed, otherwise it would be replaced by the out of the writeTextFile
> +  placeholderToSubstVar = builtins.replaceStrings [ "${placeholder "out"}" ] [ "@out@" ];
> +

```suggestion
```
