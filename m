From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Wed, 21 Dec 2022 07:46:16 +0000
Message-ID: <206559.rc1054070483@nixpkgs.nixlore.dev>
In-Reply-To: <206559.rc1053844739@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev> <206559.rc1053844739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#discussion_r1054070483
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -2,27 +2,27 @@
> [...]
> -    ./remove_qtwebengine_install_hack.patch
> -  ];
> -
>    cmakeFlags = [
> +    # Set version string via cmake so `git` won't be required
> +    "-DMUSESCORE_VERSION=${version}"
> +    "-DMUSESCORE_VERSION_FULL=${version}"
>      "-DMUSESCORE_BUILD_CONFIG=release"

> According to [musescore/MuseScore#release-build](https://github.com/musescore/MuseScore#release-build) the setting these days is this instead:

Thanks for the suggestion. Nixpkgs' cmake setup hook sets that flag automatically. Hence `MUSESCORE_BUILD_CONFIG` can be removed. I updated the commit.
