From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 30 Mar 2021 16:49:04 +0000
Message-ID: <113244.rc604267634@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.6c4a9c6c6eec@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.6c4a9c6c6eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r604267634
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -0,0 +1,200 @@
> [...]
> +        Address to bind to.
> +      '';
> +    };
> +
> +    python = mkOption {
> +      internal = true;
> +      type = types.package;
> +      default = python;

```suggestion
      default = python.withPackages (ps: with ps; [ ... ]);
      defaultText = "python.withPackages (ps: with ps; [ ... ])";
```
Would there be any reason to add your own packages? If not, this should be `pkgs.python` and then we use `cfg.python.withPackages` elsewhere. That way, it would still be possible to override packages.
