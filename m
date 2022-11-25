From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: use postPatch for copying in package-lock.json
Date: Fri, 25 Nov 2022 21:49:13 +0000
Message-ID: <202914.rc1032694862@nixpkgs.nixlore.dev>
In-Reply-To: <202914.rc1032694212@nixpkgs.nixlore.dev>
References: <202914@nixpkgs.nixlore.dev> <202914.rc1032694212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202914#discussion_r1032694862
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-stage-control/default.nix b/pkgs/applications/audio/open-stage-control/default.nix
> @@ -11,10 +11,10 @@ buildNpmPackage rec {
> [...]
>  
> -  patches = [
> -    # Use generated package-lock.json since upstream does not provide one in releases
> -    ./package-lock.json.patch
> -  ];
> +  # Use generated package-lock.json since upstream does not provide one in releases
> +  postPatch = ''
> +    cp -T ${./package-lock.json} ./package-lock.json

It should be!

I didn't want there to be a chance that the package-lock.json link ends up in some output and ends up having nixpkgs in the closure though

I'll do some testing and see if that actually happens or not. If not, I don't mind changing it
