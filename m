From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: add openasar option
Date: Tue, 21 Jun 2022 22:56:55 +0000
Message-ID: <178507.rc903134399@nixpkgs.nixlore.dev>
In-Reply-To: <178507.patch.64938ed39181@nixpkgs.nixlore.dev>
References: <178507@nixpkgs.nixlore.dev> <178507.patch.64938ed39181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178507#discussion_r903134399
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -61,8 +61,11 @@ let
>        ++ lib.optionals (branch == "ptb") [ "aarch64-darwin" ];
>    };
>    package = if stdenv.isLinux then ./linux.nix else ./darwin.nix;
> +
> +  openasar = if withOpenASAR then pkgs.callPackage ./openasar.nix { } else null;

Why not use the `callPackage` already extract above?
