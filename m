From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: support strings with absolute paths in `disabledModules`
Date: Tue, 30 Aug 2022 19:34:55 +0000
Message-ID: <188289.rc958858435@nixpkgs.nixlore.dev>
In-Reply-To: <188289.patch.e2cc36197053@nixpkgs.nixlore.dev>
References: <188289@nixpkgs.nixlore.dev> <188289.patch.e2cc36197053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188289#discussion_r958858435
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -433,7 +433,9 @@ rec {
>        # modules recursively. It returns the final list of unique-by-key modules
>        filterModules = modulesPath: { disabled, modules }:
>          let
> -          moduleKey = m: if isString m then toString modulesPath + "/" + m else toString m;
> +          moduleKey = m: if isString m && ((builtins.substring 0 1 m) != "/")

```suggestion
          moduleKey = m: if isString m && (builtins.substring 0 1 m != "/")
```
