From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanctity: init at 1.2.1
Date: Thu, 03 Mar 2022 08:55:51 +0000
Message-ID: <162007.rc818440131@nixpkgs.nixlore.dev>
In-Reply-To: <162007.rc818235508@nixpkgs.nixlore.dev>
References: <162007@nixpkgs.nixlore.dev> <162007.rc818235508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162007#discussion_r818440131
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sanctity/default.nix b/pkgs/tools/misc/sanctity/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "1.2.1";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "papojari";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-1bgk4HxWdefhNFeEQrg9Jvj3aMvzFfIJl+eYK/AgX5g=";

`sha256` is just checksum for the content you fetched hence verifies the content is intended.
Since `sha256` is unique (at least for now can safely assume to be), nix *thinks* there is derivation in your `/nix/store` and that is what you wanted. And continues to build using the commit/revision `v0.7.3`. And you built v0.7.3 before so it doesn't fail. For more about this you can read manual 11.1 Caveats
Yeah, clearly lack of documentation for `fetchFromGitea` but all fetchers live in the directory `pkgs/build-support` 
so I find that fetcher there. 
It is good to use `nixpkgs-review` this package more or less assume ignores what's in `/nix/store`
So build failure is reproducable for you as well.
