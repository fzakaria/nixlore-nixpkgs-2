From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-conduit: 0.4.0 -> 0.5.0
Date: Wed, 18 Jan 2023 04:52:11 +0000
Message-ID: <211309.rc1073093467@nixpkgs.nixlore.dev>
In-Reply-To: <211309.patch.95a0c5aacc43@nixpkgs.nixlore.dev>
References: <211309@nixpkgs.nixlore.dev> <211309.patch.95a0c5aacc43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211309#discussion_r1073093467
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-conduit/default.nix b/pkgs/servers/matrix-conduit/default.nix
> @@ -2,16 +2,25 @@
> [...]
>  
> -  cargoSha256 = "sha256-vE44I8lQ5VAfZB4WKLRv/xudoZJaFJGTT/UuumTePBU=";
> +  # https://github.com/rust-lang/cargo/issues/11192
> +  # https://github.com/ruma/ruma/issues/1441
> +  depsExtraArgs.postBuild = ''
> +    sed 's/serde = { workspace = true/serde = { features = [ "derive" ], version = "*"/g' -i $name/ruma*/Cargo.toml
> +    sed 's/tracing = { workspace = true.*/tracing = { version = "*" }/g' -i $name/ruma*/Cargo.toml
> +    sed 's/workspace = true/version = "*"/g' -i $name/ruma*/Cargo.toml

Minor nitpick, but I'd do this which I think is easier to read:

``` sh
    sed -i $name/ruma*/Cargo.toml \
      -e 's/serde = { workspace = true/serde = { features = [ "derive" ], version = "*"/g' \
      -e 's/tracing = { workspace = true.*/tracing = { version = "*" }/g' \
      -e 's/workspace = true/version = "*"/g'
```
