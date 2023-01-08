From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokemon-colorscripts-mac: init at stable=2021-08-10
Date: Sun, 08 Jan 2023 18:32:57 +0000
Message-ID: <186455.rc1064184740@nixpkgs.nixlore.dev>
In-Reply-To: <186455.patch.940f5a5b7277@nixpkgs.nixlore.dev>
References: <186455@nixpkgs.nixlore.dev> <186455.patch.940f5a5b7277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186455#discussion_r1064184740
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pokemon-colorscripts-mac/default.nix b/pkgs/applications/misc/pokemon-colorscripts-mac/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +    substituteInPlace install.sh --replace /usr/local $out
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/opt
> +    mkdir -p $out/bin
> +    ./install.sh

```suggestion
    runHook preInstall

    mkdir -p $out/opt
    mkdir -p $out/bin
    ./install.sh
    
    runHook postInstall    
```
