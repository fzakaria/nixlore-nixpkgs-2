From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fac-build: init at 0.5.3
Date: Sun, 13 Sep 2020 06:56:30 +0000
Message-ID: <97868.rc487490885@nixpkgs.nixlore.dev>
In-Reply-To: <97868.patch.16beff405dd7@nixpkgs.nixlore.dev>
References: <97868@nixpkgs.nixlore.dev> <97868.patch.16beff405dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97868#discussion_r487490885
X-GitHub-Login: danieldk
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

```suggestion
  buildInputs = [ git ];
```

Also, are you sure it is a build input? If it is only a runtime dependency, then the `postPatch` below suffices.
