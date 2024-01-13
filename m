From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkshell: amend MANPATH and INFOPATH according to inputs
Date: Sat, 13 Jan 2024 20:33:00 +0000
Message-ID: <234367.rc1451601451@nixpkgs.nixlore.dev>
In-Reply-To: <234367.patch.07c91341fd6e@nixpkgs.nixlore.dev>
References: <234367@nixpkgs.nixlore.dev> <234367.patch.07c91341fd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234367#discussion_r1451601451
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/default.nix b/pkgs/build-support/mkshell/default.nix
> @@ -28,18 +28,63 @@ let
> [...]
> +                ++ (lib.optional (stdenv ? cc) (unwrapCC stdenv.cc))
> +                ++ stdenv.defaultBuildInputs ++ stdenv.defaultNativeBuildInputs
> +                ++ stdenv.initialPath;
> +    docDrvs = lib.unique (builtins.filter lib.isDerivation docInputs);
> +    docPaths = type: lib.pipe docDrvs [
> +      (map (lib.getOutput type))
> +      (map (out: builtins.toPath "${out}/share/${type}"))
> +      (builtins.filter builtins.pathExists)

These paths are not guaranteed to be realized at eval time even if they exist. Please filter at build time instead, if at all
