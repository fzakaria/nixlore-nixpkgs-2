From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcc: 0.26.0 -> 0.28.0
Date: Tue, 11 Jul 2023 13:13:21 +0000
Message-ID: <240520.rc1259718228@nixpkgs.nixlore.dev>
In-Reply-To: <240520.rc1246513798@nixpkgs.nixlore.dev>
References: <240520@nixpkgs.nixlore.dev> <240520.rc1246513798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240520#discussion_r1259718228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bcc/default.nix b/pkgs/os-specific/linux/bcc/default.nix
> @@ -59,6 +62,10 @@ python.pkgs.buildPythonApplication rec {
>        --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
>    '';
>  
> +  preInstall = ''
> +    # required for setuptool during install
> +    export PYTHONPATH=$out/${python3.sitePackages}:$PYTHONPATH
> +  '';

> /home/x/nixpkgs/outputs/out/lib/python3.10/site-packages/

What is that path? Are you not using the sandbox?
