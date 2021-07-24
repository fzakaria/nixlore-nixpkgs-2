From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: disable checks for darwin
Date: Sat, 24 Jul 2021 15:45:01 +0000
Message-ID: <131352.rc676013788@nixpkgs.nixlore.dev>
In-Reply-To: <131352.patch.8e8f611d6f8d@nixpkgs.nixlore.dev>
References: <131352@nixpkgs.nixlore.dev> <131352.patch.8e8f611d6f8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131352#discussion_r676013788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>    makeFlags = [ "PYTHON=python" ];
>    installFlags = [ "INSTALL=install" "PREFIX=$(out)" "SETUP_PREFIX=$(out)" ];
>  
> -  doCheck = true;
> +  doCheck = !stdenv.isDarwin;

Please add a comment why you disabled tests.
