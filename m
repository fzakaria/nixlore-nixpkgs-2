From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] PHP: Bump versions
Date: Thu, 29 Dec 2022 13:44:46 +0000
Message-ID: <207605.rc1058961575@nixpkgs.nixlore.dev>
In-Reply-To: <207605.patch.8cd511dde1f7@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev> <207605.patch.8cd511dde1f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605#discussion_r1058961575
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-pecl.nix b/pkgs/build-support/build-pecl.nix
> @@ -34,4 +34,11 @@ stdenv.mkDerivation (args // {
> [...]
>    checkPhase = "NO_INTERACTON=yes make test";
> +
> +  passthru = {
> +    // This flag has been introduced for `nix-update` so that tool is able to
> +    // work correctly with PHP extensions.
> +    // See the corresponding PR: https://github.com/Mic92/nix-update/pull/123
> +    isPhpExtension = true;
> +  };

```suggestion
  passthru = passthru // {
    # This flag has been introduced for `nix-update` so that tool is able to
    # work correctly with PHP extensions.
    # See the corresponding PR: https://github.com/Mic92/nix-update/pull/123
    isPhpExtension = true;
  };
```

We probably do not want to override the whole `passthru` attr set but only add the attribute `isPhpExtension`. We should do a merge like it is done for the Ruby gems. Note that you will need to add something like `, passthru ? { }` L15.

Also, comments in Nix uses `#` :smile:
