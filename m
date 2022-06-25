From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmenu: init at 3.0.1
Date: Sat, 25 Jun 2022 10:51:23 +0000
Message-ID: <178812.rc906667836@nixpkgs.nixlore.dev>
In-Reply-To: <178812.patch.6d877c3b43a7@nixpkgs.nixlore.dev>
References: <178812@nixpkgs.nixlore.dev> <178812.patch.6d877c3b43a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178812#discussion_r906667836
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/pmenu/default.nix b/pkgs/tools/X11/pmenu/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    libX11
> +    libXext
> +    libXft
> +    libXinerama
> +    libXrender
> +  ];
> +
> +  prePatch = ''

It should be a `postPatch`.

`pre<??>` phases are useful to prepare the `<??>` phase before it runs, whereas `post<??>` serve as a "fixup" for any thing the `<??>` phase left out.
