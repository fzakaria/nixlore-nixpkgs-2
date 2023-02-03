From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Allow an "anonymous" module with key in disabledModules
Date: Fri, 03 Feb 2023 19:13:32 +0000
Message-ID: <211855.rc1096181309@nixpkgs.nixlore.dev>
In-Reply-To: <211855.patch.118bdf25a6c5@nixpkgs.nixlore.dev>
References: <211855@nixpkgs.nixlore.dev> <211855.patch.118bdf25a6c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211855#discussion_r1096181309
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/disable-module-with-key.nix b/lib/tests/modules/disable-module-with-key.nix
> @@ -0,0 +1,34 @@
> +{ lib, ... }:
> +let
> +  inherit (lib) mkOption types;
> +
> +  moduleWithKey = {
> +    key = __curPos.file + "#moduleWithKey";

```suggestion
    key = "disable-module-with-key.nix#moduleWithKey";
```

Let's not rely on an undocumented builtin if we can help it (especially one that's not available under `builtins.*`).

Same for the other module.
