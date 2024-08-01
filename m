From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Thu, 01 Aug 2024 09:56:26 +0000
Message-ID: <225051.rc1699872583@nixpkgs.nixlore.dev>
In-Reply-To: <225051.rc1697889168@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.rc1697889168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1699872583
X-GitHub-Login: ShamrockLee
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

Sorry for causing the confusion.

In my imagination, the first overriding targeting `goModules` might be buried somewhere inside the codebase, while another user made another overriding and set `vendorHash = null`.

The purpose of this documentation is to avoid the conflicts between these overridings.
