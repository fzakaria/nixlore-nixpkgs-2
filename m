From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nearcore: 1.25.0 -> 1.26.0
Date: Wed, 11 May 2022 11:31:37 +0000
Message-ID: <172550.rc870189794@nixpkgs.nixlore.dev>
In-Reply-To: <172550.rc870186911@nixpkgs.nixlore.dev>
References: <172550@nixpkgs.nixlore.dev> <172550.rc870186911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172550#discussion_r870189794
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

Right, this is update from release to rc - this whole section needs to be updated like this: https://github.com/ZentriaMC/neard-nix/blob/7006b8a0dfb833d46a9d9c00a4eda58e0205e62a/neard-rc.nix#L43-L46=, NEAR changed the method how version info is acquired.
