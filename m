From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Bump and add dart cache to flutter
Date: Fri, 30 Oct 2020 12:24:29 +0000
Message-ID: <99920.rc515060782@nixpkgs.nixlore.dev>
In-Reply-To: <99920.patch.bee3fb885fa3@nixpkgs.nixlore.dev>
References: <99920@nixpkgs.nixlore.dev> <99920.patch.bee3fb885fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99920#discussion_r515060782
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8635,7 +8635,11 @@ in
> [...]
>    flutterPackages =
>      recurseIntoAttrs (callPackage ../development/compilers/flutter { });
> -  flutter = flutterPackages.stable;
> +  flutter = {
> +    stable = flutterPackages.stable;
> +    beta = flutterPackages.beta;
> +    dev = flutterPackages.dev;
> +  };

usually we don't define new attrsets in `all-packages.nix`, would you mind applying the following?
```suggestion
  flutter = flutterPackages.stable;
  flutter-beta = flutterPackages.beta;
  flutter-dev = flutterPackages.dev;
```
besides that, LGTM
