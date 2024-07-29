From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Mon, 29 Jul 2024 05:18:55 +0000
Message-ID: <225051.rc1694570703@nixpkgs.nixlore.dev>
In-Reply-To: <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1694570703
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -62,6 +62,82 @@ The following is an example expression using `buildGoModule`:
> [...]
> +    finalAttrs: previousAttrs: {
> +      goModules = previousAttrs.goModules.overrideAttrs (
> +        finalModAttrs: previousModAttrs: {
> +          FOO = "foo";
> +        }
> +      );
> +    }
> +  );

Same formatting suggestion here as above:

```suggestion
  pet-foo = pet.overrideAttrs (finalAttrs: previousAttrs: {
    goModules = previousAttrs.goModules.overrideAttrs (
      finalModAttrs: previousModAttrs: {
        FOO = "foo";
      }
    );
  });
```
