From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itm: init at 0.3.1
Date: Thu, 11 Nov 2021 00:50:36 +0000
Message-ID: <143750.rc747121134@nixpkgs.nixlore.dev>
In-Reply-To: <143750.rc741526413@nixpkgs.nixlore.dev>
References: <143750@nixpkgs.nixlore.dev> <143750.rc741526413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143750#discussion_r747121134
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/itm/default.nix b/pkgs/development/tools/rust/itm/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "rust-embedded";
> +    repo = "itm";
> +    rev = "96d7710f2ba8f915668e95d67e0def961567c195";
> +    sha256 = "15pa0ydm19vz8p3wairpx3vqzc55rp4lgki143ybgw44sgf8hraj";
> +  };
> +
> +  cargoSha256 = "1d748vh1ig8r0cd70lsnw9fdmanic4jxxibbbagd5mrh8462v64v";
> +  cargoPatches = [ ./cargo_lock.patch ];

So, after some digging I've learned that this tool only exists up to the 0.3.1 release of this tool. I want to package up this tool to make it easier for others following along with the Rust-Embedded Discovery using NixOS, but it looks like the CLI tool I'm trying to package has been extracted into another non-compatible tool [here](https://github.com/japaric/itm-tools).

The book still calls for this tool to be used (see https://docs.rust-embedded.org/discovery/03-setup/index.html#itmdump) so I think it's still appropriate to package this up at least until the Discovery book is reworked to reference this other tool.
