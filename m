From: "rrix" <rrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchfiles: substitute version for distinfo
Date: Mon, 08 Aug 2022 20:09:23 +0000
Message-ID: <178900.rc940621995@nixpkgs.nixlore.dev>
In-Reply-To: <178900.rc906666380@nixpkgs.nixlore.dev>
References: <178900@nixpkgs.nixlore.dev> <178900.rc906666380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178900#discussion_r940621995
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/watchfiles/default.nix b/pkgs/development/python-modules/watchfiles/default.nix
> @@ -60,6 +60,10 @@ buildPythonPackage rec {
>      cd tests
>    '';
>  
> +  postUnpack = ''
> +    substituteInPlace source/watchfiles/version.py --replace "VERSION = '0.0.dev0'" "VERSION = '${version}'"

I see that it was upgraded recently -- samuelcolvin still has it marked as 0.0.0 still but now changed through CI in the cargo.toml instead of this version.py :( https://github.com/samuelcolvin/watchfiles/blob/main/Cargo.toml#L3

    /nix/store/abnl8nmixagckblw8s0kqqglm3ajzn8h-python3.10-watchfiles-0.15.0/lib/python3.10/site-packages/watchfiles-0.0.0.dist-info
