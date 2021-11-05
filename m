From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] makeWrapperAuto: init (declarative wrappers - RFC0075)
Date: Fri, 05 Nov 2021 09:36:29 +0000
Message-ID: <144722.rc743509785@nixpkgs.nixlore.dev>
In-Reply-To: <144722.patch.f8eaee525bcb@nixpkgs.nixlore.dev>
References: <144722@nixpkgs.nixlore.dev> <144722.patch.f8eaee525bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144722#discussion_r743509785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix b/pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  }: let
> +    inputsWrapInfo = lib.concatStringsSep " " (
> +      builtins.map (input: "${lib.getDev input}/nix-support/wrappers.json") (
> +        buildInputs ++ propagatedBuildInputs
> +      )
> +    );
> +    envInfoFile = builtins.toFile "env-info.json" (builtins.toJSON envInfo);
> +  in /* sh */ ''

```suggestion
  in /* bash */ ''
```

otherwise shellcheck will complain about [[ being undefined.
