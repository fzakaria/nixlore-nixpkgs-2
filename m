From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiobookshelf: init at 2.2.15
Date: Sun, 29 Jan 2023 16:17:04 +0000
Message-ID: <213265.rc1090001121@nixpkgs.nixlore.dev>
In-Reply-To: <213265.patch.c37e12ca1ac8@nixpkgs.nixlore.dev>
References: <213265@nixpkgs.nixlore.dev> <213265.patch.c37e12ca1ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213265#discussion_r1090001121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/audiobookshelf/default.nix b/pkgs/servers/audiobookshelf/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/opt/client
> +    cp -r index.js server package* $out/opt/
> +    cp -r ${client}/lib/node_modules/${pname}-client/dist $out/opt/client/dist
> +    mkdir $out/bin
> +
> +    echo '#!${stdenv.shell}

We should put the wrapper into an extra file if it gets that big.
