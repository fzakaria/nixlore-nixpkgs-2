From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 8.0.33-53.BETA -> 8.0.34-stable
Date: Tue, 18 May 2021 17:45:13 +0000
Message-ID: <123515.rc634616555@nixpkgs.nixlore.dev>
In-Reply-To: <123515.rc634541050@nixpkgs.nixlore.dev>
References: <123515@nixpkgs.nixlore.dev> <123515.rc634541050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123515#discussion_r634616555
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
> @@ -1,61 +1,92 @@
> [...]
> -    cp -a resources/icons $out/share
> -
> -    # Wrap the application with Electron.
> -    makeWrapper "${electron_11}/bin/electron" "$out/bin/${pname}" \
> -      --add-flags "$out/share/${pname}/resources/app.asar" \
> -      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}"
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/1password

Since I'm about to have more than one commit, should I squash them and apply that title to the one resulting commit?
