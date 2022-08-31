From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dataexplorer: init at 3.6.2
Date: Wed, 31 Aug 2022 23:19:55 +0000
Message-ID: <187023.rc960097632@nixpkgs.nixlore.dev>
In-Reply-To: <187023.patch.16013ac6c483@nixpkgs.nixlore.dev>
References: <187023@nixpkgs.nixlore.dev> <187023.patch.16013ac6c483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187023#discussion_r960097632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dataexplorer/default.nix b/pkgs/applications/science/electronics/dataexplorer/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  installPhase = ''
> +    ant -Dprefix=$out/share/ -f build/build.xml install
> +
> +    # see $installdir/DataExplorer for the upstream wrapper script but we make
> +    # our own instead
> +    mkdir -p $out/bin
> +    installdir=$out/share/DataExplorer

That is only used twice. I think we should inline that.
