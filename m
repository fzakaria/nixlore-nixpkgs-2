From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Tue, 30 Jul 2024 14:31:37 +0000
Message-ID: <225051.rc1697077188@nixpkgs.nixlore.dev>
In-Reply-To: <225051.rc1696550487@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.rc1696550487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1697077188
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -62,6 +62,56 @@ The following is an example expression using `buildGoModule`:
> [...]
> +
> +```nix
> +let
> +  pet-foo = pkgs.overrideAttrs (finalAttrs: previousAttrs: {
> +      passthru = previousAttrs.passthru // {
> +        overrideModAttrs = lib.composeExtensions previousAttrs.passthru.overrideModAttrs (
> +          finalModAttrs: previousModAttrs: {
> +            # goModules-specific overriding goes here

Hmm then how about this as an example:

```nix
overrideModAttrs = old: {
  postBuild = ''
    substituteInPlace vendor/github.com/example/repo/file.go
      --replace-fail "panic(err)" ""
  '';
```

Although it is not very realistic, this helps the reader guess what files the overriding may apply to.
