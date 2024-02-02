From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trrntzip: init at 1.1
Date: Fri, 02 Feb 2024 03:05:34 +0000
Message-ID: <253132.rc1475467170@nixpkgs.nixlore.dev>
In-Reply-To: <253132@nixpkgs.nixlore.dev>
References: <253132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253132#discussion_r1475467170
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/trrntzip/default.nix b/pkgs/tools/archivers/trrntzip/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = "trrntzip";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-EqGvP1HbO2PhSoYelhTY0edfwDg2W6LtjoijCoLL5a4=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ zlib ];

Looks like there's some optionals features involving bzip2: https://github.com/0-wiz-0/trrntzip/blob/29d141d02bb677f593b76cf5fead59ef6056eb3d/src/contrib/zip.c#L1003

Not sure how important it is.
