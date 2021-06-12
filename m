From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skytemple-files: add support for patches
Date: Sat, 12 Jun 2021 15:23:11 +0000
Message-ID: <126676.rc650403750@nixpkgs.nixlore.dev>
In-Reply-To: <126676.patch.b826265c4864@nixpkgs.nixlore.dev>
References: <126676@nixpkgs.nixlore.dev> <126676.patch.b826265c4864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126676#discussion_r650403750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skytemple-files/default.nix b/pkgs/development/python-modules/skytemple-files/default.nix
> @@ -8,9 +8,26 @@ buildPythonPackage rec {
> [...]
> +    sha256 = "sha256-/S0otBujwO/IMiLKgA2o8wlD6xk1/DpwOAfemojV9NU=";
> +    fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    # fix patching https://github.com/SkyTemple/skytemple-files/pull/128
> +    # merged, remove for next update
> +    (fetchurl {

You must use fetchpatch here and update the has.
