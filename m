From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dataexplorer: init at 3.6.2
Date: Sun, 04 Sep 2022 08:59:18 +0000
Message-ID: <187023.rc962277466@nixpkgs.nixlore.dev>
In-Reply-To: <187023.rc960097072@nixpkgs.nixlore.dev>
References: <187023@nixpkgs.nixlore.dev> <187023.rc960097072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187023#discussion_r962277466
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dataexplorer/default.nix b/pkgs/applications/science/electronics/dataexplorer/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  nativeBuildInputs = [ jdk ant makeWrapper ];
> +
> +  buildPhase = ''
> +    ant -f build/build.xml dist
> +  '';
> +
> +  doCheck = false;
> +  # Missing dependencies (e.g. junit). Does not work.

Yes and it would still fail, because the Ant build.xml hardcodes some paths to the junit jar file and it seems it uses a different version than available in Nixpkgs. The [pkg in Arch Linux](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=dataexplorer) (for an older version) also doesn't run the unit tests.
