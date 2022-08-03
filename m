From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: statically link spdlog
Date: Wed, 03 Aug 2022 15:29:41 +0000
Message-ID: <185016.rc936806859@nixpkgs.nixlore.dev>
In-Reply-To: <185016.patch.2d6481a4fd35@nixpkgs.nixlore.dev>
References: <185016@nixpkgs.nixlore.dev> <185016.patch.2d6481a4fd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185016#discussion_r936806859
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -51,6 +50,21 @@ let
> [...]
> +      rev = "refs/tags/v${version}";
> +      sha256 = "sha256-D29jvDZQhPscaOHlrzGN1s7/mXlcsovjbqYpXd7OM50=";
> +    };
> +    patch = fetchurl {
> +      url = "https://wrapdb.mesonbuild.com/v2/spdlog_${version}-1/get_patch";
> +      sha256 = "sha256-PDjyddV5KxKGORECWUMp6YsXc3kks0T5gxKrCZKbdL4=";
> +    };
> +  };

Wouldn't it be better to use our `spdlog.src` for this?
