From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbacktrace: Add support for NIX_DEBUG_INFO_DIRS
Date: Sun, 05 Mar 2023 00:45:09 +0000
Message-ID: <207611.rc1125578779@nixpkgs.nixlore.dev>
In-Reply-To: <207611.rc1061587656@nixpkgs.nixlore.dev>
References: <207611@nixpkgs.nixlore.dev> <207611.rc1061587656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207611#discussion_r1125578779
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbacktrace/default.nix b/pkgs/development/libraries/libbacktrace/default.nix
> @@ -1,22 +1,52 @@
> [...]
>    configureFlags = [
> -    "--enable-static=${yesno enableStatic}"
> -    "--enable-shared=${yesno enableShared}"
> +    (lib.enableFeature enableStatic "static")
> +    (lib.enableFeature enableShared "shared")
>    ];
> +
> +  doCheck = true;

Only enabling them on linux.
