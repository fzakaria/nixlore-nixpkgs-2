From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Wed, 31 Jul 2024 04:42:08 +0000
Message-ID: <225051.rc1697889168@nixpkgs.nixlore.dev>
In-Reply-To: <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1697889168
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -62,6 +62,62 @@ The following is an example expression using `buildGoModule`:
> [...]
> +                --replace-fail "panic(err)" ""
> +            '';
> +          }
> +        );
> +      };
> +    }
> +  );
> +  pet-vendored = pet-foo.overrideAttrs { vendorHash = null; };

This is a bit surprising, perhaps the paragraph above should mention why you set `vendorHash = null;`? Or perhaps explain this here in a a comment? (I think I understood correctly this is because you set `overrideModAttrs`...)
