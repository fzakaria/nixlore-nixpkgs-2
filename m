From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda-packages: add functional-linear-algebra library at v0.1
Date: Wed, 14 Oct 2020 12:38:40 +0000
Message-ID: <100466.rc504641825@nixpkgs.nixlore.dev>
In-Reply-To: <100466.r508299528@nixpkgs.nixlore.dev>
References: <100466@nixpkgs.nixlore.dev> <100466.r508299528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100466#discussion_r504641825
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/fla/default.nix b/pkgs/development/libraries/agda/fla/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +  src = fetchFromGitHub {
> +    repo = "functional-linear-algebra";
> +    owner = "ryanorendorff";
> +    rev = "v${version}";
> +    sha256 = "09ri3jmgp9jjwi1mzv4c3w6rvcmyx6spa2qxpwlcn0f4bmfva6wm";
> +  };
> +
> +in import src

Alas that doesn't work in `nixpkgs` as far as I know :( I think it's not possible to import nix files from other repos. You will have to copy the agda derivation from there.

Probably that's what the build error is complaining about.

The good news is that once this is merged, you can probably import `agda.packages.functional-linear-algebra` and override its `src` to the local source.
