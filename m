From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumneko-lua-language-server: init at 1.11.2
Date: Thu, 07 Jan 2021 23:18:12 +0000
Message-ID: <108093.rc553648973@nixpkgs.nixlore.dev>
In-Reply-To: <108093.rc550730671@nixpkgs.nixlore.dev>
References: <108093@nixpkgs.nixlore.dev> <108093.rc550730671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108093#discussion_r553648973
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sumneko-lua-language-server/default.nix b/pkgs/development/tools/sumneko-lua-language-server/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    cd 3rd/luamake
> +    ninja -f ninja/linux.ninja
> +    cd ../..
> +    ./3rd/luamake/luamake rebuild
> +  '';

This is exactly what I did: https://github.com/mjlbach/nixpkgs/blob/sumneko_build_failure/pkgs/development/tools/sumneko-lua-language-server/default.nix

```
https://github.com/mjlbach/nixpkgs/blob/78628a94ca35b49b06d938dbe010c399ef765548/pkgs/development/tools/sumneko-lua-language-server/default.nix#L24-L34
  patching sources
  applying patch /nix/store/3fsc6p3wsv5ainwhjm22agzx13aqx99z-sumneko_home_expansion.patch
  patching file main.lua
  configuring
  no configure script, doing nothing
  building
  build flags: -j8 -l8 -f ninja/linux.ninja
  ninja: error: loading 'ninja/linux.ninja': No such file or directory
error: --- Error ---------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
build of '/nix/store/i8xzv17v3n4z28yr6786k5a2gjvl78xs-sumneko-lua-language-server-1.9.0.drv' failed
```
