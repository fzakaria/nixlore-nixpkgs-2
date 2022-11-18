From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: 1.18.3 -> 1.20.0
Date: Fri, 18 Nov 2022 11:35:46 +0000
Message-ID: <200554.rc1026336055@nixpkgs.nixlore.dev>
In-Reply-To: <200554.rc1025813691@nixpkgs.nixlore.dev>
References: <200554@nixpkgs.nixlore.dev> <200554.rc1025813691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200554#discussion_r1026336055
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

That is probably a good idea to change!

It also didn't work in this case, though, because `buildNpmPackage` does not pass `postPatch` to the `fetchNpmDeps` call (only `patches`) and I can't override the deps fetcher manually with the way it is structured (not without forgoing `buildNpmPackage` and manually inlining all of the relevant code and adding hooks and such in this package)

Also the diagnostic message suggested using a patch file so I figured that was the most supported path for the issue where upstream does not provide a package-lock.json
