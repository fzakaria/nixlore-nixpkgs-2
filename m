From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirakurun: build with yarn2nix
Date: Mon, 06 Sep 2021 13:56:18 +0000
Message-ID: <136794.rc702920471@nixpkgs.nixlore.dev>
In-Reply-To: <136794.rc702495182@nixpkgs.nixlore.dev>
References: <136794@nixpkgs.nixlore.dev> <136794.rc702495182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136794#discussion_r702920471
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mirakurun/default.nix b/pkgs/applications/video/mirakurun/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  phases = [ "installPhase" ];
> +
> +  mirakurun = mkYarnPackage rec {
> +    inherit pname version src;
> +
> +    yarnNix = ./yarn.nix;
> +    yarnLock = ./yarn.lock;
> +    packageJSON = ./package.json;

I brought this back because removing it made the evaluation checks unhappy for whatever reason.
