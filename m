From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quarto 1.3
Date: Fri, 21 Jul 2023 15:12:41 +0000
Message-ID: <232090.rc1270793697@nixpkgs.nixlore.dev>
In-Reply-To: <232090.patch.c3e920b7e39c@nixpkgs.nixlore.dev>
References: <232090@nixpkgs.nixlore.dev> <232090.patch.c3e920b7e39c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232090#discussion_r1270793697
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -11,14 +11,18 @@
>  , makeWrapper
>  , python3
>  , extraPythonPackages ? ps: with ps; []
> +
> +# Allow overriding the Python and R used by Quarto
> +, QUARTO_PYTHON ? "${python3.withPackages (ps: with ps; [ jupyter ipython ] ++ (extraPythonPackages ps))}/bin/python3"

We might also want to save the constructed python wrapper in an attribute so the user can get it back out (e.g. to play around with in a devShell).
