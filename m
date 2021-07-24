From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: disable checks for darwin
Date: Sat, 24 Jul 2021 15:48:58 +0000
Message-ID: <131352.rc676014184@nixpkgs.nixlore.dev>
In-Reply-To: <131352.rc676013788@nixpkgs.nixlore.dev>
References: <131352@nixpkgs.nixlore.dev> <131352.rc676013788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131352#discussion_r676014184
X-GitHub-Login: tnias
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

done
