From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-application: init at 3.0.3
Date: Mon, 20 Sep 2021 22:57:27 +0000
Message-ID: <138587.rc712569652@nixpkgs.nixlore.dev>
In-Reply-To: <138587.patch.7489dfad8b40@nixpkgs.nixlore.dev>
References: <138587@nixpkgs.nixlore.dev> <138587.patch.7489dfad8b40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138587#discussion_r712569652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-application/default.nix b/pkgs/development/python-modules/python3-application/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    sha256 = "sha256-oscUI/Ag/UXmAi/LN1pPTdyqQe9aAfeQzhKFxaTmW3A=";
> +  };
> +
> +  patches = [
> +    # Apply bugfix commit that is not yet part of a release
> +    (fetchpatch {
> +      name = "fix-time-import.patch";
> +      url = "https://github.com/AGProjects/${pname}/commit/695f7d769e69c84e065872ffb403157d0af282fd.patch";

This should not use pname here but the string literal. If pname is ever changed the FOD is not validated and potentially we are using cached files which are not reproducible. Also I cannot click on that link to inspect the patch in the source file.
