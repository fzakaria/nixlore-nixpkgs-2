From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zinc: init at version 0.3.5
Date: Sun, 04 Dec 2022 21:43:23 +0000
Message-ID: <202764.rc1039034640@nixpkgs.nixlore.dev>
In-Reply-To: <202764.patch.18fc6612f571@nixpkgs.nixlore.dev>
References: <202764@nixpkgs.nixlore.dev> <202764.patch.18fc6612f571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202764#discussion_r1039034640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/zinc/default.nix b/pkgs/servers/search/zinc/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    # (can't symlink; "can't embed irregular file")
> +    cp -rf ${web} web/dist
> +  '';
> +  buildPhase = ''
> +    runHook preBuild
> +    go build \
> +      -o zinc \
> +      -ldflags="-s -w -X github.com/zinclabs/zinc/pkg/meta.Version=${version} -X github.com/zinclabs/zinc/pkg/meta.CommitHash=${src.rev} -X github.com/zinclabs/zinc/pkg/meta.BuildDate=19691231" \

Please use nixos default date for the build date
