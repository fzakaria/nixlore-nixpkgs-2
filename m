From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-leptos: init at 0.1.8
Date: Tue, 02 May 2023 12:17:18 +0000
Message-ID: <215400.rc1182469210@nixpkgs.nixlore.dev>
In-Reply-To: <215400.rc1146283039@nixpkgs.nixlore.dev>
References: <215400@nixpkgs.nixlore.dev> <215400.rc1146283039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215400#discussion_r1182469210
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-leptos/default.nix b/pkgs/development/tools/rust/cargo-leptos/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-z4AqxvKu9E8GGMj6jNUAAWeqoE/j+6NoAEZWeNZ+1BA=";
> +  };
> +
> +  cargoSha256 = "sha256-w/9W4DXbh4G5DZ8IGUz4nN3LEjHhL7HgybHqODMFzHw=";
> +
> +  nativeBuildInputs = [ pkg-config openssl ];

`openssl` should be in only `buildInputs` as it's used by `openssl-sys`, and `pkg-config` only in `nativeBuildInputs` as it's required for cargo to find C deps. Not sure about Darwin stuff but I have no way to test
