From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windmill: init at 1.60.0
Date: Sat, 14 Jan 2023 21:10:55 +0000
Message-ID: <186810.rc1070421021@nixpkgs.nixlore.dev>
In-Reply-To: <186810.patch.be4a41abc677@nixpkgs.nixlore.dev>
References: <186810@nixpkgs.nixlore.dev> <186810.patch.be4a41abc677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186810#discussion_r1070421021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/windmill/default.nix b/pkgs/servers/windmill/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  cargoPatches = [
> +    ./Cargo.lock.patch
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config makeWrapper swagger-cli ];
> +
> +  buildInputs = [ openssl go pythonEnv deno go nsjail bash rustfmt-nightly lld ];

If the packages are only used in postFixup, they don't need to be listed here.
