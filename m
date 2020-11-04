From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sublime-music: 0.11.7 -> 0.11.10
Date: Wed, 04 Nov 2020 10:52:20 +0000
Message-ID: <99663.rc517257884@nixpkgs.nixlore.dev>
In-Reply-To: <99663.patch.f5ae7e4dd77d@nixpkgs.nixlore.dev>
References: <99663@nixpkgs.nixlore.dev> <99663.patch.f5ae7e4dd77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99663#discussion_r517257884
X-GitHub-Login: jtojnar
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

Would be nice if upstream install script could install these but does not look like poetry supports that at the moment: https://github.com/python-poetry/poetry/issues/890
