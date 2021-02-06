From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypoint: 0.2.0 -> 0.2.1
Date: Sat, 06 Feb 2021 14:10:16 +0000
Message-ID: <112148.rc571439958@nixpkgs.nixlore.dev>
In-Reply-To: <112148.patch.d4ed7e3d6c96@nixpkgs.nixlore.dev>
References: <112148@nixpkgs.nixlore.dev> <112148.patch.d4ed7e3d6c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112148#discussion_r571439958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/waypoint/default.nix b/pkgs/applications/networking/cluster/waypoint/default.nix
> @@ -1,46 +1,59 @@
> [...]
>    installPhase = ''
> -    mkdir -p $out/bin
> -    mv waypoint{,-entrypoint} $out/bin/
> +    install -D waypoint $out/bin/waypoint
>    '';
>  
> +  dontPatchELF = true;
> +  dontPatchShebangs = true;

Why do we want this?
