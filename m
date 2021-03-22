From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: 1.1.46.916.g416cacf1 -> 1.1.55.494.gca75f788
Date: Mon, 22 Mar 2021 16:08:10 +0000
Message-ID: <116805.rc598862862@nixpkgs.nixlore.dev>
In-Reply-To: <116805.rc597519130@nixpkgs.nixlore.dev>
References: <116805@nixpkgs.nixlore.dev> <116805.rc597519130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116805#discussion_r598862862
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
> @@ -78,11 +79,10 @@ stdenv.mkDerivation {
> [...]
> +    sha512 = "5d61a2d5b26be651620ab5d18d3a204d8d7b09dcec8a733ddc176c44cb43e9176c4350933ebe4498b065ba219113f3226c13bea9659da738fe635f41d01db303";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> -  buildInputs = [ squashfsTools ];
> +  nativeBuildInputs = [ makeWrapper squashfsTools ];
>  
>    dontStrip = true;

Good catch. This was already included in the original commit (f81bc24790895bb06e3ead3d684042e94fc2c87a). I'd say there is a good chance that it is not needed (anymore). I think we should generally not require unrelated improvements on update PRs though.
