From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Wed, 15 Nov 2023 15:16:42 +0000
Message-ID: <122608.rc1394352334@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc1394092790@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc1394092790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1394352334
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -931,26 +938,30 @@ rec {
> [...]
> +          inherit debug;
> +          closureRoots = optionals includeStorePaths [ baseJson customisationLayer ];
> +          excludePaths = [ baseJson customisationLayer ];
> +          pipeline =
> +            if layeringPipeline != null
> +            then layeringPipeline
> +            else import
> +              ./popularity-contest-layaring-pipeline.nix

Seems like. Thanks!
