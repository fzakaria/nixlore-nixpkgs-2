From: "kaliumxyz" <kaliumxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micropro: init at 0.4
Date: Tue, 09 Jun 2020 06:04:32 +0000
Message-ID: <89689.rc437156975@nixpkgs.nixlore.dev>
In-Reply-To: <89689.rc436356126@nixpkgs.nixlore.dev>
References: <89689@nixpkgs.nixlore.dev> <89689.rc436356126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89689#discussion_r437156975
X-GitHub-Login: kaliumxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minipro/default.nix b/pkgs/development/tools/minipro/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  name = "minipro-0.4";
> +
> +  src = fetchGit {
> +    url = "https://gitlab.com/DavidGriffith/minipro.git";
> +    rev = "896fe7d9d6f1e77931626d273e880856884ee6d8";
> +  };
> +
> +  PKG_CONFIG = "${pkg-config}/bin/pkg-config";

Yes, the makeFile fails to find pkg-config, adding it here will set the environment variable and bypass it looking for the binary `pkg-config`
