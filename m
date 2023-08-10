From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.sel init at 0.4.0
Date: Thu, 10 Aug 2023 17:00:34 +0000
Message-ID: <247479.rc1290430293@nixpkgs.nixlore.dev>
In-Reply-To: <247479.patch.84d3fc750284@nixpkgs.nixlore.dev>
References: <247479@nixpkgs.nixlore.dev> <247479.patch.84d3fc750284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247479#discussion_r1290430293
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sel/default.nix b/pkgs/development/ocaml-modules/sel/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "A simple event library";
> +    homepage = "https://github.com/gares/sel/";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.maximedenes ];
> +    platforms = lib.platforms.all;

FYI, `buildDunePackage` sets a default value to `meta.platforms`, unless explicitly overridden as done here. The default value is `ocaml.meta.platforms` so is probably more accurate than `all`.
