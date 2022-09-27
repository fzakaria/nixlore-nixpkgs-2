From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Tue, 27 Sep 2022 14:36:22 +0000
Message-ID: <177272.rc981332338@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r981332338
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -207,6 +242,68 @@ let
> [...]
> +    following methods:
> +
> +    a) Temporarily ignore all warnings using an environment variable:
> +
> +        $ export NIXPKGS_IGNORE_WARNINGS=1
> +        ${flakeNote}
> +    b) For `nixos-rebuild` you can add ‘${lib.getName pkg}’ to
> +      `nixpkgs.config.ignoreWarningsPackages` inside configuration.nix,

```suggestion
    b) For `nixos-rebuild` you can add ‘${ignorePattern}’ to
      `nixpkgs.config.ignoreWarnings` inside configuration.nix,
```
