From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/darwin-builder: add disk space options
Date: Tue, 04 Apr 2023 15:07:47 +0000
Message-ID: <224480.rc1157400332@nixpkgs.nixlore.dev>
In-Reply-To: <224480.patch.6015c83f1ec4@nixpkgs.nixlore.dev>
References: <224480@nixpkgs.nixlore.dev> <224480.patch.6015c83f1ec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224480#discussion_r1157400332
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
> @@ -61,3 +61,74 @@ builders-use-substitutes = true
> [...]
> +  };
> +
> +  outputs = { self, darwin, nixpkgs, ... }@inputs:
> +  let
> +
> +    inherit (darwin.lib) darwinSystem;
> +    pkgs = nixpkgs.legacyPackages.aarch64-darwin;
> +    system = pkgs.stdenv.hostPlatform.system;

```suggestion
    system = "aarch64-darwin";
    pkgs = nixpkgs.legacyPackages."${system}";
```
