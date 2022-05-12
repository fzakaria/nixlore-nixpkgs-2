From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Thu, 12 May 2022 11:58:53 +0000
Message-ID: <147486.rc871291616@nixpkgs.nixlore.dev>
In-Reply-To: <147486.rc869371278@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.rc869371278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r871291616
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -35,54 +64,48 @@ let
> [...]
> +      version = "7.4.0";
> +      src =
> +        if stdenv.isDarwin then
> +          fetchurl
> +            {
> +              url = "https://www.mrc-lmb.cam.ac.uk/mosflm/mosflm/ver${builtins.replaceStrings [ "." ] [ "" ] version}/pre-built/mosflm-osx-64-noX11.zip";
> +              sha256 = "1da5wimv3kl8bccp49j69vh8gi28cn7axg59lrmb38s68c618h7j";
> +            }

I tried this, but nixpkgs-fmt reverts the change. I'd like to stick with that if it's okay with you
