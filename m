From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.phalcon: init at 5.3.0
Date: Fri, 08 Sep 2023 14:32:56 +0000
Message-ID: <254026.rc1319952023@nixpkgs.nixlore.dev>
In-Reply-To: <254026.patch.e57f9b53d7a1@nixpkgs.nixlore.dev>
References: <254026@nixpkgs.nixlore.dev> <254026.patch.e57f9b53d7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254026#discussion_r1319952023
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/phalcon/default.nix b/pkgs/development/php-packages/phalcon/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "phalcon";
> +  version = "5.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "phalcon";
> +    repo = "cphalcon";
> +    rev = "v${version}";
> +    sha256 = "sha256-82DJ+Qx0OYhw9Nv6FkAoyBec8WWfAiqNfBU9Ll/8RfA=";

```suggestion
    hash = "sha256-82DJ+Qx0OYhw9Nv6FkAoyBec8WWfAiqNfBU9Ll/8RfA=";
```

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
