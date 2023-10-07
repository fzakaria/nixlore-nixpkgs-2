From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Sat, 07 Oct 2023 14:50:25 +0000
Message-ID: <181866.rc1349530707@nixpkgs.nixlore.dev>
In-Reply-To: <181866.rc1346654651@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.rc1346654651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r1349530707
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xu4/default.nix b/pkgs/games/xu4/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    libXcursor
> +    libxml2
> +    faun
> +  ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  # there's no `install` target

> A make install target does exist. 

Ah I see it's been added in 1.1 :+1: https://github.com/xu4-engine/u4/commit/bb02ea4c95c0af0534b6cf3e4112f37510e2ee28
However it includes `u4upgrade.zip` and I haven't been able to find its license so I'm packaging that separately ( https://github.com/NixOS/nixpkgs/pull/185063 ).

> It installs the dist/xu4.desktop item though, which for some reason is ignored and remade below.

Using your desktop file now as of https://github.com/NixOS/nixpkgs/pull/181866/commits/571e02812f5da12fd851557ebbacea72fc7b5121 :+1: 

> Also, why does the binary get copied as $out/share/xu4?

This is so that `bin` is clean and only contains a single binary (a small wrapper, it's pretty common in Nix) and not the modules and other files.
