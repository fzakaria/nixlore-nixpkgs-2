From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/locate Add support for plocate
Date: Sun, 23 Jan 2022 20:34:28 +0000
Message-ID: <156185.rc790327825@nixpkgs.nixlore.dev>
In-Reply-To: <156185.patch.7af99c286c15@nixpkgs.nixlore.dev>
References: <156185@nixpkgs.nixlore.dev> <156185.patch.7af99c286c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156185#discussion_r790327825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -221,57 +247,67 @@ in {
> [...]
> +      # on the command line, but not by environment variable.
> +      script = if isMorPLocate then
> +        let
> +          toFlags = x:
> +            optional (cfg.${x} != [ ])
> +            "--${lib.toLower x} '${concatStringsSep " " cfg.${x}}'";
> +          args =
> +            concatLists (map toFlags [ "pruneFS" "pruneNames" "prunePaths" ]);

```suggestion
          args = concatLists (map toFlags [ "pruneFS" "pruneNames" "prunePaths" ]);
```
