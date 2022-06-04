From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limitcpu: init at 2.7
Date: Sat, 04 Jun 2022 15:47:42 +0000
Message-ID: <176139.rc889577316@nixpkgs.nixlore.dev>
In-Reply-To: <176139.patch.d0cdd897c347@nixpkgs.nixlore.dev>
References: <176139@nixpkgs.nixlore.dev> <176139.patch.d0cdd897c347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176139#discussion_r889577316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cpulimit/default.nix b/pkgs/tools/misc/cpulimit/default.nix
> @@ -1,27 +1,29 @@
> [...]
>  
> -  buildFlags = with stdenv; [ (
> -    if isDarwin then "osx"
> -    else if isFreeBSD then "freebsd"
> -    else "cpulimit"
> -  ) ];
> +  patches = [ ./remove-sys-sysctl.h.patch ]
> +    ++ lib.optional stdenv.isDarwin ./get-missing-basename.patch;

Can we make the patch so that it works on all platforms and is always included? This prevents bit rotting and breakages when people only test on linux.
