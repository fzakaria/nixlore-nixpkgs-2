From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beebeep: init at 5.8.4
Date: Sat, 01 Apr 2023 00:31:56 +0000
Message-ID: <214118.rc1155025746@nixpkgs.nixlore.dev>
In-Reply-To: <214118.patch.d1380c07b153@nixpkgs.nixlore.dev>
References: <214118@nixpkgs.nixlore.dev> <214118.patch.d1380c07b153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214118#discussion_r1155025746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/beebeep/default.nix b/pkgs/applications/office/beebeep/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    qtmultimedia
> +    qtx11extras
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m755 -D beebeep $out/bin/beebeep
> +    autoPatchelf $out/bin/.beebeep-wrapped

Shouldn't this already be done by autopatchelfHook?
