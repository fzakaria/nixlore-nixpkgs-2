From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: add openasar option
Date: Thu, 23 Jun 2022 15:14:51 +0000
Message-ID: <178507.rc905153095@nixpkgs.nixlore.dev>
In-Reply-To: <178507.rc905150497@nixpkgs.nixlore.dev>
References: <178507@nixpkgs.nixlore.dev> <178507.rc905150497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178507#discussion_r905153095
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -61,8 +61,11 @@ let
> [...]
>    };
>    package = if stdenv.isLinux then ./linux.nix else ./darwin.nix;
> +
> +  openasar = if withOpenASAR then callPackage ./openasar.nix { } else null;
> +
>    packages = (builtins.mapAttrs
> -    (_: value: callPackage package (value // { inherit src version; meta = meta // { mainProgram = value.binaryName; }; }))
> +    (_: value: callPackage package (value // { inherit src version openasar; meta = meta // { mainProgram = value.binaryName; }; }))

But if you want to refactor in this PR, I would be grateful.
