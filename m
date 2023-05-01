From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdwatcher: init at 2.2.4, alice-lg: init at 6.0.0, nixos/birdwatcher: init, nixos/alice-lg: init
Date: Mon, 01 May 2023 16:57:16 +0000
Message-ID: <226830.rc1181719165@nixpkgs.nixlore.dev>
In-Reply-To: <226830.rc1173658884@nixpkgs.nixlore.dev>
References: <226830@nixpkgs.nixlore.dev> <226830.rc1173658884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226830#discussion_r1181719165
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/alice-lg/default.nix b/pkgs/servers/alice-lg/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +      mv build $out
> +
> +      runHook postInstall
> +    '';
> +  };
> +
> +  preBuild = ''
> +    cp -R ${ui}/ ui/build/

lndir doesn't exist on my system and `ln -s -d ${ui} ui/build` for a symbolic link of the directory causes the go build to throw an error: `ui/assets.go:12:12: pattern build/*: cannot embed file build/asset-manifest.json: in non-directory build`
