From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmenu: init at 0.1.2
Date: Mon, 13 Mar 2023 15:42:29 +0000
Message-ID: <218300.rc1134190233@nixpkgs.nixlore.dev>
In-Reply-To: <218300.patch.c4c109f8215e@nixpkgs.nixlore.dev>
References: <218300@nixpkgs.nixlore.dev> <218300.patch.c4c109f8215e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218300#discussion_r1134190233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wmenu/default.nix b/pkgs/applications/misc/wmenu/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    (fetchpatch {
> +      url = "https://git.sr.ht/~adnano/wmenu/commit/ba10072cdec9b0d4b51bcf305ff27dcf3003ae42.patch";
> +      hash = "sha256-XF7xmEnsKlExMJQ5iS7wQG9Ja6ocrR0YvQuWFfByKVA=";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config meson ninja ];
> +  buildInputs = [ cairo pango wayland wayland-protocols libxkbcommon scdoc ];

wayland-protocols and scdoc go to nativeBuildInputs. Can be double checked with ``strictDeps = true``
