From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libserdes: init at 6.2.0
Date: Wed, 09 Jun 2021 11:07:17 +0000
Message-ID: <126095.rc648198164@nixpkgs.nixlore.dev>
In-Reply-To: <126095.patch.d3858d4abbd7@nixpkgs.nixlore.dev>
References: <126095@nixpkgs.nixlore.dev> <126095.patch.d3858d4abbd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126095#discussion_r648198164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libserdes/default.nix b/pkgs/development/libraries/libserdes/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  setOutputFlags = false;
> +
> +  preConfigure = ''
> +    configureFlags="$configureFlags --libdir=''${!outputLib}/lib --includedir=''${!outputInclude}/include"
> +  '';
> +
> +  preInstall = ''
> +    installFlags="$installFlags pkgconfigdir=''${!outputDev}/lib/pkgconfig"

You are using *Flags wrong. They should be arrays.
