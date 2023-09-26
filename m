From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Tue, 26 Sep 2023 17:19:13 +0000
Message-ID: <254813.rc1337552582@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1337552582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rosenpass.nix b/nixos/tests/rosenpass.nix
> @@ -0,0 +1,164 @@
> [...]
> +    let
> +      etcPath = config: name: "/etc/" + config.environment.etc.${name}.target;
> +
> +      shared = peer: { config
> +                     , modulesPath
> +                     , ...
> +                     }: {
> +        imports = [ "${modulesPath}/services/networking/rosenpass.nix" ];

```suggestion
      shared = peer: { config, modulesPath, ... }: {
        imports = [ "${modulesPath}/services/networking/rosenpass.nix" ];
```
I wouldn't allign here to keep the code shorter
