From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Thu, 06 Jan 2022 09:25:27 +0000
Message-ID: <150595.rc779408771@nixpkgs.nixlore.dev>
In-Reply-To: <150595.patch.b8504e9b84e2@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.patch.b8504e9b84e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r779408771
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19492,17 +19494,17 @@ with pkgs;
> [...]
> -    inherit lib pkgs;
> +    inherit lib pkgs stdenv;
>      qt5 = qt514;
>    });
>  
>    libsForQt515 = recurseIntoAttrs (import ./qt5-packages.nix {
> -    inherit lib pkgs;
> +    inherit lib pkgs stdenv;

This is not needed anymore.
