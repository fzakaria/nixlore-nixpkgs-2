From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkshell: amend MANPATH and INFOPATH according to inputs
Date: Sun, 14 Jan 2024 09:48:10 +0000
Message-ID: <234367.rc1451696081@nixpkgs.nixlore.dev>
In-Reply-To: <234367.rc1451601663@nixpkgs.nixlore.dev>
References: <234367@nixpkgs.nixlore.dev> <234367.rc1451601663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234367#discussion_r1451696081
X-GitHub-Login: cmm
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

TBH I'm still not quite clear on the eval-time/build-time distinction in Nixpkgs and where/how it manifests (except in the context of Hydra, which does not seem relevant here?).  For example, this whole binding (`docPathShellHook`) ultimately gets computed to yield the string value of `shellHook` -- so, presumably, `shellHook` is computed at "eval time"?  And what even _is_ "build-time" in the context of a devshell?

(That said, I think `lib.unique` here can in principle be safely dropped)
