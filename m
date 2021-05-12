From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-embed: 0.8.0 -> 0.10.1
Date: Wed, 12 May 2021 16:58:30 +0000
Message-ID: <122513.rc631228781@nixpkgs.nixlore.dev>
In-Reply-To: <122513.rc631223842@nixpkgs.nixlore.dev>
References: <122513@nixpkgs.nixlore.dev> <122513.rc631223842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122513#discussion_r631228781
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-embed/default.nix b/pkgs/development/tools/rust/cargo-embed/default.nix
> @@ -1,22 +1,22 @@
> [...]
> -    owner = "probe-rs";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "0klkgl7c42vhqxj6svw26lcr7rccq89bl17jn3p751x6281zvr35";
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "1s6qwsqrr9y7hdpn23k2vcic19j4zbwisbxyp8bi7qc68329hf44";
>    };

Not easily possible, the release is not tagged. I could pester upstream to push the tags, but it's easier to just fetch the crate, since that's the "official" source for the code anyways (it's normally installed through `cargo install`, which would fetch from crates.io and not github).
