From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Tue, 26 Jan 2021 00:02:51 +0000
Message-ID: <109393.rc564125012@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.3f144583c923@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.3f144583c923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r564125012
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee-clef.nix b/pkgs/applications/networking/bee/bee-clef.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/share/bee-clef/
> +    mkdir -p $out/lib/systemd/system/
> +    cp packaging/bee-clef.service $out/lib/systemd/system/

Possibly I missed some conversation earlier, but I think it makes sense to patch `.service` files in the package so they aren't **completely** useless out of the box. `ExecStart=/usr/sbin/bee ...` -> `ExecStart=/nix/store/.../bin/bee ...` is less confusing and more useful overall. But I concede, we will be overriding the `ExecStart` anyways, so practically speaking it is a moot point.
