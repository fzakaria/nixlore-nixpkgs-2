From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nut: update forgotten FOD, various cleanups
Date: Tue, 23 May 2023 12:20:14 +0000
Message-ID: <233031.rc1202223147@nixpkgs.nixlore.dev>
In-Reply-To: <233031.patch.a99c630c2762@nixpkgs.nixlore.dev>
References: <233031@nixpkgs.nixlore.dev> <233031.patch.a99c630c2762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233031#discussion_r1202223147
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nut/default.nix b/pkgs/applications/misc/nut/default.nix
> @@ -8,42 +8,46 @@ stdenv.mkDerivation rec {
> [...]
> +  # should delete the services that NUT installs?
> +
>    enableParallelBuilding = true;
>  
> -  env.NIX_CFLAGS_COMPILE = toString [ "-std=c++14" ];
> +  postInstall = ''
> +    substituteInPlace $out/lib/systemd/system-shutdown/nutshutdown \
> +      --replace /bin/sleep "/run/current-system/systemd/bin/sleep" \

This will make it work exclusively on NixOS (which covers probably 99% of use cases? fine for me), but make it unusable on a non-NixOS system. 
A more general approach could be to to just call `sleep` and set an appropriate path within the service definition.
