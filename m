From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Wed, 31 Jul 2024 16:12:22 +0000
Message-ID: <225051.rc1698774206@nixpkgs.nixlore.dev>
In-Reply-To: <225051.rc1697889168@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.rc1697889168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1698774206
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

`venhorHash = null` is to prevent vendoring from the Nix side by `goModules`. People set it because the source is "vendored" (contains the `vendor` directory), and they would like to use such vendoring. For example, the Apptainer project provided vendored source tarballs in each release when the project was still known as Singularity.

If a user would like to use the `goModules` vendoring instead of the upstream one, they would set `deleteVendor = true` instead.
