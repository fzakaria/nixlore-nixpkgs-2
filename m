From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cgit: init
Date: Mon, 06 Jun 2022 21:29:04 +0000
Message-ID: <167319.rc890585579@nixpkgs.nixlore.dev>
In-Reply-To: <167319.rc890550603@nixpkgs.nixlore.dev>
References: <167319@nixpkgs.nixlore.dev> <167319.rc890550603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167319#discussion_r890585579
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
> @@ -0,0 +1,192 @@
> [...]
> +        }
> +      '';
> +
> +in
> +{
> +  options = {
> +    services.cgit = mkOption {
> +      type = types.listOf (types.submodule ({ config, ... }: {

you could do the same with attrsOf.
```
services.cgit."git.example.com" = { ... };
services.cgit."git.example.com2" = { nginx.virtualHost = "git.example.com"; nginx.location = "/git"; }
```

also I'm not sure if having multiple cgits on one instance is a common usecase.
attrs are generally preferred because they can be referenced again at some other point or can be overridden which is not possible with lists
