From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-conduit: 0.4.0 -> 0.5.0
Date: Fri, 20 Jan 2023 12:38:32 +0000
Message-ID: <211309.rc1082470045@nixpkgs.nixlore.dev>
In-Reply-To: <211309.patch.95a0c5aacc43@nixpkgs.nixlore.dev>
References: <211309@nixpkgs.nixlore.dev> <211309.patch.95a0c5aacc43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211309#discussion_r1082470045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-conduit/default.nix b/pkgs/servers/matrix-conduit/default.nix
> @@ -1,17 +1,29 @@
> [...]
> +  # https://github.com/rust-lang/cargo/issues/11192
> +  # https://github.com/ruma/ruma/issues/1441
> +  postPatch = ''
> +    pushd $cargoDepsCopy
> +    sed -i ruma*/Cargo.toml \
> +      -e 's/serde = { workspace = true/serde = { features = [ "derive" ], version = "*"/g' \
> +      -e 's/tracing = { workspace = true.*/tracing = { version = "*" }/g' \
> +      -e 's/workspace = true/version = "*"/g'

I would rather use a patch here to make the change more obvious and fail if some part does not apply with the next update.
