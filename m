From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sublime-music: 0.11.7 -> 0.11.10
Date: Wed, 04 Nov 2020 17:41:47 +0000
Message-ID: <99663.rc517519868@nixpkgs.nixlore.dev>
In-Reply-To: <99663.rc517257884@nixpkgs.nixlore.dev>
References: <99663@nixpkgs.nixlore.dev> <99663.rc517257884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99663#discussion_r517519868
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
> @@ -51,10 +52,20 @@ python3Packages.buildPythonApplication rec {
>    # https://github.com/NixOS/nixpkgs/issues/56943
>    strictDeps = false;
>  
> +  postInstall = ''
> +    install -Dm444 sublime-music.desktop      -t $out/share/applications

I don't want to hard-code the installation of the `.desktop` and icon files into the upstream package. Even if Poetry supported it, I think it would cause issues if users do a `--user` install.
