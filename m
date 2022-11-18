From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: 1.18.3 -> 1.20.0
Date: Fri, 18 Nov 2022 01:24:13 +0000
Message-ID: <200554.rc1025900189@nixpkgs.nixlore.dev>
In-Reply-To: <200554.rc1025813691@nixpkgs.nixlore.dev>
References: <200554@nixpkgs.nixlore.dev> <200554.rc1025813691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200554#discussion_r1025900189
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-stage-control/default.nix b/pkgs/applications/audio/open-stage-control/default.nix
> @@ -1,29 +1,26 @@
> [...]
> +    hash = "sha256-XgwlRdwUSl4gIRKqk6BnMAKarVvp291zk8vmNkuRWKo=";
>    };
>  
> -  strictDeps = true;
> +  patches = [
> +    # Use generated package-lock.json since upstream does not provide one in releases
> +    ./package-lock.json.patch
> +  ];

Well it was in the code, not the documentation, in a diagnostic: https://github.com/NixOS/nixpkgs/blob/67f352e497f55a26404f334ead855f3b29ea76cb/pkgs/build-support/node/fetch-npm-deps/default.nix#L122

But basically only `patches` will make it into the `fetchNpmDeps` call, not any phase hooks: https://github.com/NixOS/nixpkgs/blob/67f352e497f55a26404f334ead855f3b29ea76cb/pkgs/build-support/node/build-npm-package/default.nix#L32-L36

I had it written originally like you have, and I can for sure confirm that it does not work without wrapping it in a patch (which is unfortunate -- it feels a bit hacky but so is a project that doesn't distribute a package-lock.json in releases I guess)
