From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Tue, 30 Aug 2022 15:20:13 +0000
Message-ID: <188272.rc958621919@nixpkgs.nixlore.dev>
In-Reply-To: <188272.patch.be8355f54153@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.patch.be8355f54153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r958621919
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/gomod2nix/default.nix b/pkgs/build-support/go/gomod2nix/default.nix
> @@ -0,0 +1,431 @@
> [...]
> +    concatStringsSep replaceStrings removePrefix optionalString pathExists
> +    optional concatMapStrings fetchers filterAttrs mapAttrs mapAttrsToList
> +    warnIf optionalAttrs platforms
> +    ;
> +
> +  parseGoMod = import ./parser.nix;
> +
> +  removeExpr = refs: ''remove-references-to ${concatMapStrings (ref: " -t ${ref}") refs}'';

```suggestion
  removeExpr = refs: "remove-references-to ${concatMapStrings (ref: " -t ${ref}") refs}";
```

the other normal quotes are within `${}` so it should be fine to just use normal quotes
