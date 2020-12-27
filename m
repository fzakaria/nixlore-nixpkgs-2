From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsh: init at 0.7.2
Date: Sun, 27 Dec 2020 23:32:35 +0000
Message-ID: <99565.rc549176450@nixpkgs.nixlore.dev>
In-Reply-To: <99565.rc532104773@nixpkgs.nixlore.dev>
References: <99565@nixpkgs.nixlore.dev> <99565.rc532104773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99565#discussion_r549176450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vsh/default.nix b/pkgs/tools/misc/vsh/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  # vendor dir is already part of repository
> +  vendorSha256 = null;
> +
> +  # make sure version gets set at compile time
> +  buildPhase = ''
> +    go install -ldflags "-X main.vshVersion=v${version}"
> +  '';

> Which other packages are you referring to? Any examples?

Some package that does it like this https://github.com/NixOS/nixpkgs/blob/4a8ed1661dcc22f90f24c80c9ab1f88a43d71563/pkgs/tools/misc/duf/default.nix#L18

> Further, is there any official conventions on this?

If there is a flag or flagsArray use this because usually it does way more in the background which we do not want to overwrite.
