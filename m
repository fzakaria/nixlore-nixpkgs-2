From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stash: init at 0.15.0
Date: Sat, 21 May 2022 18:48:34 +0000
Message-ID: <173799.rc878748441@nixpkgs.nixlore.dev>
In-Reply-To: <173799.patch.cddac052378d@nixpkgs.nixlore.dev>
References: <173799@nixpkgs.nixlore.dev> <173799.patch.cddac052378d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173799#discussion_r878748441
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/stash/default.nix b/pkgs/servers/stash/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  name = "stash-${version}";
> +
> +  executable = fetchurl {
> +    inherit (plat) sha256;
> +    url = "https://github.com/stashapp/stash/releases/download/v${version}/stash-${plat.name}";
> +    executable = true;
> +  };

Could you please build the application via `buildGoModule` and don't ship pre-build binaries. If it is not possible to build the application within the nixpkgs, please mark the license as proprietary.
