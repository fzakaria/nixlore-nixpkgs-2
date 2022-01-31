From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv
Date: Mon, 31 Jan 2022 13:19:45 +0000
Message-ID: <116274.rc795661685@nixpkgs.nixlore.dev>
In-Reply-To: <116274.patch.bace9f322af4@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev> <116274.patch.bace9f322af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274#discussion_r795661685
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -179,6 +179,19 @@ let
> [...]
> +        })
> +      ] ++ overlays;
> +      # due to the increased size of the stdenv we need to cheat a bit
> +      crossSystem = stdenv.hostPlatform // {
> +        useUutilsCoreutils = true;
> +        config = "${stdenv.hostPlatform.linuxArch}-pc-linux-gnu";
> +      };
> +    } else throw "Musl libc only supports Linux systems.";

Nit: copy&paste "Musl".
