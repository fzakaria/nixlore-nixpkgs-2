From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/darwin-builder: add disk space options
Date: Tue, 04 Apr 2023 15:19:27 +0000
Message-ID: <224480.rc1157416261@nixpkgs.nixlore.dev>
In-Reply-To: <224480.patch.6015c83f1ec4@nixpkgs.nixlore.dev>
References: <224480@nixpkgs.nixlore.dev> <224480.patch.6015c83f1ec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224480#discussion_r1157416261
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
> @@ -61,3 +61,74 @@ builders-use-substitutes = true
> [...]
> +        ];
> +        virtualisation.host.pkgs = pkgs;
> +      };
> +    };
> +  in {
> +
> +    darwinConfigurations = rec {
> +      machine1 = darwinSystem rec {

I believe these `rec`s are unused:

```suggestion
    darwinConfigurations = {
      machine1 = darwinSystem {
```
