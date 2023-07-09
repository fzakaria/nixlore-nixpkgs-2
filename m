From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nut: update forgotten FOD, various cleanups
Date: Sun, 09 Jul 2023 20:44:29 +0000
Message-ID: <233031.rc1257539472@nixpkgs.nixlore.dev>
In-Reply-To: <233031.rc1202223147@nixpkgs.nixlore.dev>
References: <233031@nixpkgs.nixlore.dev> <233031.rc1202223147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233031#discussion_r1257539472
X-GitHub-Login: SuperSandro2000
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

```suggestion
      --replace /bin/sleep "${coreutils}/bin/sleep" \
```
