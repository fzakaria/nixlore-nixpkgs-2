From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: fix missing gsettings-schemas dependency
Date: Mon, 08 May 2023 19:34:21 +0000
Message-ID: <230375.rc1187816748@nixpkgs.nixlore.dev>
In-Reply-To: <230375.patch.8aafc553aeeb@nixpkgs.nixlore.dev>
References: <230375@nixpkgs.nixlore.dev> <230375.patch.8aafc553aeeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230375#discussion_r1187816748
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
> @@ -76,6 +76,19 @@ let
> [...]
> +    case ":$XDG_DATA_DIRS:" in
> +      *:/usr/local/share:*) ;;
> +      *) export XDG_DATA_DIRS="$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}/usr/local/share" ;;
> +    esac
> +    case ":$XDG_DATA_DIRS:" in
> +      *:/usr/share:*) ;;
> +      *) export XDG_DATA_DIRS="$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}/usr/share" ;;
> +    esac

guess it should also be added to pkgs/build-support/build-fhs-userenv/env.nix
