From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quarto 1.3
Date: Fri, 21 Jul 2023 16:19:37 +0000
Message-ID: <232090.rc1270860594@nixpkgs.nixlore.dev>
In-Reply-To: <232090.rc1270786362@nixpkgs.nixlore.dev>
References: <232090@nixpkgs.nixlore.dev> <232090.rc1270786362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232090#discussion_r1270860594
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

I need to override it to `""`.
