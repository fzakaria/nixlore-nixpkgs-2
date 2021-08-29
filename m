From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lite-xl: init at 2.0.1
Date: Sun, 29 Aug 2021 13:55:21 +0000
Message-ID: <136095.rc698020228@nixpkgs.nixlore.dev>
In-Reply-To: <136095.patch.edfd0b67c38b@nixpkgs.nixlore.dev>
References: <136095@nixpkgs.nixlore.dev> <136095.patch.edfd0b67c38b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136095#discussion_r698020228
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lite-xl/default.nix b/pkgs/applications/editors/lite-xl/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +    # this patch makes meson fallback to local dependency instead of fetching it.
> +    ./meson-fallback.patch
> +    # this patch replaces unpack() with table.unpack(). this should be removed when the next release is proposed (2.0.2). Check PR #435.
> +    ./table-unpack.patch
> +  ];
> +
> +  # Nix automatically tries to run meson
> +  configurePhase = " ";

Maybe `dontUseMesonConfigure` (not familiar with this package, are you sure we have to do this?)
