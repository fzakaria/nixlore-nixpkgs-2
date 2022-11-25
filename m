From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: use postPatch for copying in package-lock.json
Date: Fri, 25 Nov 2022 22:19:38 +0000
Message-ID: <202914.rc1032700092@nixpkgs.nixlore.dev>
In-Reply-To: <202914.rc1032694212@nixpkgs.nixlore.dev>
References: <202914@nixpkgs.nixlore.dev> <202914.rc1032694212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202914#discussion_r1032700092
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

Oh yeah Nix copies the individual file to the store for these types of references anyway so it doesn't matter

Aside from that, the testing showed that `package-lock.json` isn't packed in `npm pack` and so it isn't present in the output anyway with the default install hook or the custom phase here

So yeah I'll push the change in a moment!
