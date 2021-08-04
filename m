From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmce: 21.0.0 -> 21.2.0
Date: Wed, 04 Aug 2021 07:34:43 +0000
Message-ID: <120072.rc682363374@nixpkgs.nixlore.dev>
In-Reply-To: <120072.patch.5cdbd94cf945@nixpkgs.nixlore.dev>
References: <120072@nixpkgs.nixlore.dev> <120072.patch.5cdbd94cf945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120072#discussion_r682363374
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11633,9 +11633,12 @@ in
> [...]
> -    inherit (darwin.apple_sdk.frameworks) Foundation;
> -  }) graalvm8-ce graalvm11-ce;
> +  graalCEPackages =
> +    recurseIntoAttrs (callPackage ../development/compilers/graalvm/community-edition {
> +      inherit (darwin.apple_sdk.frameworks) Foundation;
> +    });
> +  graalvm8-ce = graalCEPackages.graalvm8-ce;
> +  graalvm11-ce = graalCEPackages.graalvm11-ce;

```suggestion
  graalvmCEPackages =
    recurseIntoAttrs (callPackage ../development/compilers/graalvm/community-edition {
      inherit (darwin.apple_sdk.frameworks) Foundation;
    });
  graalvm8-ce = graalvmCEPackages.graalvm8-ce;
  graalvm11-ce = graalvmCEPackages.graalvm11-ce;
```
