From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 21 Jul 2023 14:23:50 +0000
Message-ID: <177272.rc1270737242@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1270737242
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -117,28 +124,105 @@ let
> [...]
> +        handlers = mkOption {
> +          type = with types; attrsOf (attrsOf handlerType);
> +          default = {};
> +          description = ''
> +            Specify how to handle packages with problems.
> +            Each key has the format `packageName.problemName`, each value is one of "error", "warn" or "ignore".
> +
> +            This option takes precedence over anything in `handlers.matchers`.

```suggestion
            This option takes precedence over anything in `problems.matchers`.
```
