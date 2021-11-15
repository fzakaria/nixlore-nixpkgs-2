From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellaris: init at 3.1.2.50367
Date: Mon, 15 Nov 2021 12:03:44 +0000
Message-ID: <141610.rc749262934@nixpkgs.nixlore.dev>
In-Reply-To: <141610.patch.3136cd503f2b@nixpkgs.nixlore.dev>
References: <141610@nixpkgs.nixlore.dev> <141610.patch.3136cd503f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141610#discussion_r749262934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-gog-package/default.nix b/pkgs/build-support/build-gog-package/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # This was written for Stellaris, and might need tweaking to work with other games.
> +  installPhase = ''
> +    mkdir -p $out
> +    echo '  copying files'
> +    cp -R data/noarch $out/data
> +    echo '  installing executables'
> +    makeWrapper $out/data/game/$pname $out/bin/$pname
> +    install -Dm644 -t $out/share/applications $desktopItem/share/applications/*

Please use copyDesktopItems
