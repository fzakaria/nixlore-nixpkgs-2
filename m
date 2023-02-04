From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Allow an "anonymous" module with key in disabledModules
Date: Sat, 04 Feb 2023 00:27:35 +0000
Message-ID: <211855.rc1096405070@nixpkgs.nixlore.dev>
In-Reply-To: <211855.patch.118bdf25a6c5@nixpkgs.nixlore.dev>
References: <211855@nixpkgs.nixlore.dev> <211855.patch.118bdf25a6c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211855#discussion_r1096405070
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -412,10 +413,24 @@ rec {
> [...]
> -          disabledKeys = map moduleKey disabled;
> +          moduleKey = file: m:
> +            if isString m && (builtins.substring 0 1 m != "/")
> +            then
> +              toString modulesPath + "/" + m
> +
> +            else if isPath m || isString m
> +            then toString m

I'm just noticing that the previous code allowed any string-coercible value to be used. So we should arguably keep that behavior.

```suggestion
            else if isCoercibleToString m
            then toString m
```

I guess the previous string-coercing behavior wouldn't have worked for your use-case though, because neither `outPath` nor `__toString` are allowed attribute names in modules.
