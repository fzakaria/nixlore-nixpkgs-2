From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Thu, 23 Sep 2021 19:02:51 +0000
Message-ID: <107056.rc715074384@nixpkgs.nixlore.dev>
In-Reply-To: <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r715074384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +  ++ (lib.optional enableSzip "-DSZIPDIR=${szip}")
> +  ++ (if enableXWin
> +  then [ "-DX11=ON" "-DX11DIR=${xorg.libX11}" ]
> +  else [ "-DX11=OFF" ])
> +  ++ (if enableMPI
> +  then [ "-DMPI=ON" "-DMPIDIR=${libraryMPI}" ]
> +  else [ "-DMPI=OFF" ])
> +  ;

```suggestion
  lib.optional (!enablePlplotDrivers) "-DINTERACTIVE_GRAPHICS=OFF"
  ++ lib.optional (!enableWX) "-DWXWIDGETS=OFF"
  ++ lib.optional enableSzip "-DSZIPDIR=${szip}"
  ++ lib.optionals enableXWin [ "-DX11=ON" "-DX11DIR=${xorg.libX11}" ]
  ++ lib.optionals enableMPI [ "-DMPI=ON" "-DMPIDIR=${libraryMPI}" ];
```
