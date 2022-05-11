From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nearcore: 1.25.0 -> 1.26.0
Date: Wed, 11 May 2022 11:28:28 +0000
Message-ID: <172550.rc870186911@nixpkgs.nixlore.dev>
In-Reply-To: <172550.patch.3eac5383b103@nixpkgs.nixlore.dev>
References: <172550@nixpkgs.nixlore.dev> <172550.patch.3eac5383b103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172550#discussion_r870186911
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nearcore/default.nix b/pkgs/applications/blockchains/nearcore/default.nix
> @@ -1,32 +1,46 @@
> [...]
>    };
>  
> -  cargoSha256 = "sha256-EGv4CibSHL9oTAdWK7d/SOzZWPcEB16hTWlWHjKU4wc=";
> +  cargoSha256 = "sha256-nadJn8irq7ZsXFXaYIy2ub0ZdDKhfFBaOaH/DOZTUVk=";
> +
> +  postPatch = ''
> +    substituteInPlace neard/src/main.rs \
> +      --replace 'git_version!(fallback = "unknown")' '"nix:${version}"' \

One side note though: I'm not sure if you want to do this in official nixpkgs, might be better idea to include .git directory and let build script do the rest?
