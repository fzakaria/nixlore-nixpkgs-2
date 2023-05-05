From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: python3Packages.scipy: allow overriding BLAS
Date: Fri, 05 May 2023 17:09:51 +0000
Message-ID: <230131.rc1186324152@nixpkgs.nixlore.dev>
In-Reply-To: <230131.rc1186265896@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev> <230131.rc1186265896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1186324152
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -19,10 +21,15 @@
> [...]
>  buildPythonPackage rec {
>    pname = "scipy";
>    version = "1.10.1";
> -  format = "pyproject";
> +
> +  # Required to pass -Dblas options
> +  # https://github.com/scipy/scipy/issues/17244
> +  format = "build";

Sounds great, didn't know that was an option
