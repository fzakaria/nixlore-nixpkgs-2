From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 17 Apr 2023 11:59:04 +0000
Message-ID: <225401.rc1168578091@nixpkgs.nixlore.dev>
In-Reply-To: <225401.r1387859335@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.r1387859335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1168578091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-php.nix b/pkgs/build-support/php/build-php.nix
> @@ -0,0 +1,145 @@
> [...]
> +      };
> +    in
> +      writeTextDir "/config.json" (builtins.toJSON content);
> +
> +    vendor = stdenvNoCC.mkDerivation (finalVendorAttrs: {
> +      src = finalAttrs.src;
> +      version = finalAttrs.src.rev;
> +      pname = "${finalAttrs.pname}-vendor";

```suggestion
      pname = "${finalAttrs.pname}-vendor";
      inherit (finalAttrs) version src;
```
I would expect that we use version here, too.
