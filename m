From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Mon, 29 Aug 2022 09:26:52 +0000
Message-ID: <186276.rc957088021@nixpkgs.nixlore.dev>
In-Reply-To: <186276.rc957067824@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev> <186276.rc957067824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#discussion_r957088021
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix b/pkgs/development/tools/rust/cargo-pgx/buildPgxExtension.nix
> @@ -0,0 +1,177 @@
> [...]
> +      pkg-config
> +      rustPlatform.bindgenHook
> +    ];
> +
> +    postPatch = ''
> +      ${args.postPatch or ""}
> +      patchShebangs .
> +    '';

I copied and pasted this from cargo-pgx example code. I'll investigate, wether its really needed like that. Otherwise, it could simply be erased I assume and considered a responsibility of the caller.
