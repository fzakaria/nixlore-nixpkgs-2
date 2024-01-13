From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkshell: amend MANPATH and INFOPATH according to inputs
Date: Sat, 13 Jan 2024 20:34:02 +0000
Message-ID: <234367.rc1451601663@nixpkgs.nixlore.dev>
In-Reply-To: <234367.patch.07c91341fd6e@nixpkgs.nixlore.dev>
References: <234367@nixpkgs.nixlore.dev> <234367.patch.07c91341fd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234367#discussion_r1451601663
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
> @@ -28,18 +28,63 @@ let
> [...]
> +    unwrapCC = pkg: if pkg ? cc then unwrapCC pkg.cc else pkg;
> +    docInputs = builtins.concatLists (builtins.attrValues merged)
> +                # grab the unwrapped cc, as wrappers may or may not
> +                # retain doc outputs
> +                ++ (lib.optional (stdenv ? cc) (unwrapCC stdenv.cc))
> +                ++ stdenv.defaultBuildInputs ++ stdenv.defaultNativeBuildInputs
> +                ++ stdenv.initialPath;
> +    docDrvs = lib.unique (builtins.filter lib.isDerivation docInputs);

`lib.unique` has O(n²) complexity, can this be moved to build time or dropped?
