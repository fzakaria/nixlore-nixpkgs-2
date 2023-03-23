From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-leptos: init at 0.1.8
Date: Thu, 23 Mar 2023 14:30:45 +0000
Message-ID: <215400.rc1146290739@nixpkgs.nixlore.dev>
In-Reply-To: <215400.patch.31d095f4f8df@nixpkgs.nixlore.dev>
References: <215400@nixpkgs.nixlore.dev> <215400.patch.31d095f4f8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215400#discussion_r1146290739
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-leptos/default.nix b/pkgs/development/tools/rust/cargo-leptos/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "leptos-rs";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-z4AqxvKu9E8GGMj6jNUAAWeqoE/j+6NoAEZWeNZ+1BA=";
> +  };
> +
> +  cargoSha256 = "sha256-w/9W4DXbh4G5DZ8IGUz4nN3LEjHhL7HgybHqODMFzHw=";

You should be able to use `cargoLock.lockFile = "${src}/Cargo.lock";` instead of having to manually provide the hash since all the dependencies come from crates.io. I'm not sure if hydra is going to be fond of that however.
