From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Package gprbuild, xmlada, gnatcoll-* and properly build ada-mode
Date: Wed, 28 Jul 2021 10:48:37 +0000
Message-ID: <131076.rc678188989@nixpkgs.nixlore.dev>
In-Reply-To: <131076.rc676695517@nixpkgs.nixlore.dev>
References: <131076@nixpkgs.nixlore.dev> <131076.rc676695517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131076#discussion_r678188989
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gprbuild/default.nix b/pkgs/development/tools/build-managers/gprbuild/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    ln -sf ${gprbuild-boot}/share/gprconfig share/gprconfig
> +  '';
> +
> +  # no need for the install script
> +  postInstall = ''
> +    rm $out/doinstall
> +  '';
> +}

It's inherited from `gprbuild-boot`.
