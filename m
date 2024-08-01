From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Thu, 01 Aug 2024 14:18:10 +0000
Message-ID: <225051.rc1700286910@nixpkgs.nixlore.dev>
In-Reply-To: <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1700286910
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -62,6 +62,62 @@ The following is an example expression using `buildGoModule`:
> [...]
> +          }
> +        );
> +      };
> +    }
> +  );
> +  pet-vendored = pet-foo.overrideAttrs { vendorHash = null; };
> +in
> +pet-vendored

> Sorry for causing the confusion.
> 

No worries :).

> In my imagination, the first overriding targeting `goModules` might be buried somewhere inside the codebase, while another user made another overriding and set `vendorHash = null`.
> 
> The purpose of this documentation is to avoid the conflicts between these overridings.

Hmm this is a bit complicated for at this point, so I'm still not sure I understand. Let's ask this: Why not:

```suggestion
let
  pet-foo = pkgs.overrideAttrs (
    finalAttrs: previousAttrs: {
      # TODO: Explain this?
      vendorHash = null;
      passthru = previousAttrs.passthru // {
        overrideModAttrs = lib.composeExtensions previousAttrs.passthru.overrideModAttrs (
          finalModAttrs: previousModAttrs: {
            # goModules-specific overriding goes here
            postBuild = ''
              # Here you have access to the `vendor` directory.
              substituteInPlace vendor/github.com/example/repo/file.go \
                --replace-fail "panic(err)" ""
            '';
          }
        );
      };
    }
  );
in
pet-foo
```
