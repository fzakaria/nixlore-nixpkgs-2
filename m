From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-leptos: init at 0.1.8
Date: Sun, 14 May 2023 14:22:48 +0000
Message-ID: <215400.rc1193156678@nixpkgs.nixlore.dev>
In-Reply-To: <215400.patch.31d095f4f8df@nixpkgs.nixlore.dev>
References: <215400@nixpkgs.nixlore.dev> <215400.patch.31d095f4f8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215400#discussion_r1193156678
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-leptos/default.nix b/pkgs/development/tools/rust/cargo-leptos/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    owner = "leptos-rs";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-z4AqxvKu9E8GGMj6jNUAAWeqoE/j+6NoAEZWeNZ+1BA=";
> +  };
> +
> +  cargoHash = "sha256-w/9W4DXbh4G5DZ8IGUz4nN3LEjHhL7HgybHqODMFzHw=";
> +  nativeBuildInputs = optionals isLinux [ pkg-config ];

This (and below) probably ought to be `!isDarwin`, because we'd probably want to do the same thing on e.g. BSD.
