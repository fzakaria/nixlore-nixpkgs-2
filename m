From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: fix build
Date: Mon, 02 Aug 2021 08:37:33 +0000
Message-ID: <132305.rc680781601@nixpkgs.nixlore.dev>
In-Reply-To: <132305.patch.3fc1cc5c033c@nixpkgs.nixlore.dev>
References: <132305@nixpkgs.nixlore.dev> <132305.patch.3fc1cc5c033c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132305#discussion_r680781601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bazarr/default.nix b/pkgs/servers/bazarr/default.nix
> @@ -1,25 +1,28 @@
> [...]
> +    makeWrapper "${
> +      (python3.withPackages
> +        (ps: [ ps.lxml ps.numpy ps.gevent ps.gevent-websocket ])).interpreter
> +    }" \
>        $out/bin/bazarr \
> -      --add-flags "$out/src/bazarr.py" \
> -      --suffix PATH : ${lib.makeBinPath [ unrar ffmpeg ]} \
> +      --add-flags "$out/share/${pname}-${version}/bazarr.py" \

Why can't we use $out/share/bazarr and not use the version variable?
