From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nearcore: 1.25.0 -> 1.26.0
Date: Wed, 11 May 2022 12:26:30 +0000
Message-ID: <172550.rc870238382@nixpkgs.nixlore.dev>
In-Reply-To: <172550.rc870186911@nixpkgs.nixlore.dev>
References: <172550@nixpkgs.nixlore.dev> <172550.rc870186911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172550#discussion_r870238382
X-GitHub-Login: Mic92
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

Having `.git` introduces a lot of headaches because it makes the whole thing non-reproducible and leads to breaking checksums when fetching a repo.
