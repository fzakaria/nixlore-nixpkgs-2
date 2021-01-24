From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Agda don't install Everything module
Date: Sun, 24 Jan 2021 11:41:48 +0000
Message-ID: <110512.rc563279483@nixpkgs.nixlore.dev>
In-Reply-To: <110512.rc563274923@nixpkgs.nixlore.dev>
References: <110512@nixpkgs.nixlore.dev> <110512.rc563274923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110512#discussion_r563279483
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -70,13 +70,13 @@ let
> [...]
>          '';
>        };
>  in
>  {
>    mkDerivation = args: stdenv.mkDerivation (args // defaults args);
>  
> -  inherit withPackages withPackages';
> +  inherit withPackages withPackages' agdaLib;

You're absolutely right, there isn't. I first defined `agdaLib` here before I copied the approach from haskell-modules. This is an artifact I forgot to undo, sorry about that.
