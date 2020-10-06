From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gym: fix dependency constraints
Date: Tue, 06 Oct 2020 08:53:32 +0000
Message-ID: <98591.rc500113114@nixpkgs.nixlore.dev>
In-Reply-To: <98591.patch.c097e85a2f4b@nixpkgs.nixlore.dev>
References: <98591@nixpkgs.nixlore.dev> <98591.patch.c097e85a2f4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98591#discussion_r500113114
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gym/default.nix b/pkgs/development/python-modules/gym/default.nix
> @@ -14,8 +14,10 @@ buildPythonPackage rec {
> 
>    postPatch = ''
>      substituteInPlace setup.py \
> -      --replace "pyglet>=1.2.0,<=1.3.2" "pyglet"
> +      --replace "pyglet>=1.2.0,<=1.3.2" "pyglet" \
> +      --replace "cloudpickle>=1.2.0,<1.4.0" "cloudpickle~=1.2"
>    '';
> +  # cloudpickle range has been expanded in package but not yet released

For future PRs, I think it would be better to have the comment *before* the thing you're commenting on. At least that seems to be the standard. Not important enough to hold this up though.
