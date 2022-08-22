From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ante: init at unstable-2022-08-22
Date: Mon, 22 Aug 2022 12:29:14 +0000
Message-ID: <187607.rc951378764@nixpkgs.nixlore.dev>
In-Reply-To: <187607.rc951207013@nixpkgs.nixlore.dev>
References: <187607@nixpkgs.nixlore.dev> <187607.rc951207013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187607#discussion_r951378764
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ante/default.nix b/pkgs/development/compilers/ante/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jfecher";
> +    repo = "ante";
> +    rev = "832a8545fab6cdfeb0215bbdd774e48679a7611b";
> +    sha256 = "sha256-AGsAsdnjPFQUaeS4eai0gpyfJ8wLvND6YKvEc427a7s=";
> +  };
> +  cargoSha256 = "sha256-WwwV7UCFMcUt+IbF2Nvz0MFlCbayiCfneSHauPo3Rlw=";
> +  cargoDepsName = pname;

It's not actually required. I only set the `cargoDepsName` since it was mentioned in the rust framework docs and didn't stop to think if it had to be there. There's no reason to override the name vendored dependencies in this case. I'm gonna fixup that change.
