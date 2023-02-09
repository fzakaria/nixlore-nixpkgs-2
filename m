From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Allow an "anonymous" module with key in disabledModules
Date: Thu, 09 Feb 2023 19:52:59 +0000
Message-ID: <211855.rc1101950572@nixpkgs.nixlore.dev>
In-Reply-To: <211855.patch.118bdf25a6c5@nixpkgs.nixlore.dev>
References: <211855@nixpkgs.nixlore.dev> <211855.patch.118bdf25a6c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211855#discussion_r1101950572
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -412,10 +416,30 @@ rec {
> [...]
> +              then m
> +              else toString modulesPath + "/" + m
> +
> +            else if isConvertibleWithToString m
> +            then
> +              if m?key
> +              then
> +                throw "Module `${file}` contains a disabledModules item that is an attribute set that can be converted to a string (${toString m}) but also has a `.key` attribute (${m.key}) with a different value. This makes it ambigous which module should be disabled."

```suggestion
            else if isConvertibleWithToString m
            then
              if m ? key && m.key != toString m
              then
                throw "Module `${file}` contains a disabledModules item that is an attribute set that can be converted to a string (${toString m}) but also has a `.key` attribute (${m.key}) with a different value. This makes it ambigous which module should be disabled."
```
