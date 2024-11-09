From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sat, 09 Nov 2024 17:08:29 +0000
Message-ID: <122608.rc1835472788@nixpkgs.nixlore.dev>
In-Reply-To: <122608.patch.6cecfd8ad723@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.patch.6cecfd8ad723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1835472788
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -999,26 +1008,30 @@ rec {
> [...]
> -          [ baseJson customisationLayer ]
> -        );
> -        overallClosure = writeText "closure" (lib.concatStringsSep " " closureRoots);
> -
> -        # These derivations are only created as implementation details of docker-tools,
> -        # so they'll be excluded from the created images.
> -        unnecessaryDrvs = [ baseJson overallClosure customisationLayer ];
> +        layersJsonFile = buildPackages.dockerMakeLayers {

for people who would like to experiment with different ways of grouping paths into layers, this could now be  override (at pkgs level) in order to inject arbitrary code for generating layers 

probably not the most friendly interface but at least it's an improvement over status quo of `streamLayeredImage` being [tightly coupled to referencesByPopularity  approach](https://github.com/NixOS/nixpkgs/blob/172cb3ef53e126bf2a81b00667e5c0c351dd0476/pkgs/build-support/docker/default.nix#L1068-L1084)

I'd be happy to iterate on this in order to make the injection of layering logic more user friendly.
