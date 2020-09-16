From: "dpercy" <dpercy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fac-build: init at 0.5.3
Date: Wed, 16 Sep 2020 01:26:21 +0000
Message-ID: <97868.rc489106986@nixpkgs.nixlore.dev>
In-Reply-To: <97868.rc487490885@nixpkgs.nixlore.dev>
References: <97868@nixpkgs.nixlore.dev> <97868.rc487490885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97868#discussion_r489106986
X-GitHub-Login: dpercy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/fac/default.nix b/pkgs/development/tools/build-managers/fac/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  # workaround for missing Cargo.lock file
> +  cargoPatches = [ ./cargo-lock.patch ];
> +
> +  cargoSha256 = "sha256:1kk1d957h34z0z5xvzdrbjz99qddw20kpkrw7pn5nxnanyjavln5";
> +
> +  buildInputs = with pkgs; [ git ];

Oh nice, I didn't know about that distinction. Looks like it's only required at runtime.
