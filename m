From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quarto 1.3
Date: Fri, 21 Jul 2023 16:25:42 +0000
Message-ID: <232090.rc1270865872@nixpkgs.nixlore.dev>
In-Reply-To: <232090.rc1270793697@nixpkgs.nixlore.dev>
References: <232090@nixpkgs.nixlore.dev> <232090.rc1270793697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232090#discussion_r1270865872
X-GitHub-Login: de11n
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

Based on your comments and my intended use case (I need to override these environment variables to `""`), it might be best if we simply provide an *unwrapped* version of the Quarto build as a passthru argument, then people can wrap it however they want and the default wrapping does what it did before.
