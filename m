From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nearcore: 1.25.0 -> 1.26.0
Date: Fri, 13 May 2022 09:05:01 +0000
Message-ID: <172550.rc872164408@nixpkgs.nixlore.dev>
In-Reply-To: <172550.rc870201606@nixpkgs.nixlore.dev>
References: <172550@nixpkgs.nixlore.dev> <172550.rc870201606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172550#discussion_r872164408
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nearcore/default.nix b/pkgs/applications/blockchains/nearcore/default.nix
> @@ -1,32 +1,46 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace neard/src/main.rs \
> +      --replace 'git_version!(fallback = "unknown")' '"nix:${version}"' \
> +      --replace 'use git_version' '//use git_version'
> +  '';
> +
> +  CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";
> +  CARGO_PROFILE_RELEASE_LTO = "thin";

I enabled it. Does not seem to heavy.
