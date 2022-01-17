From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-ffmpeg: init at 4.4.1-4, use as default for jellyfin
Date: Mon, 17 Jan 2022 21:05:21 +0000
Message-ID: <151617.rc786288680@nixpkgs.nixlore.dev>
In-Reply-To: <151617.patch.e6e91ba24b43@nixpkgs.nixlore.dev>
References: <151617@nixpkgs.nixlore.dev> <151617.patch.e6e91ba24b43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151617#discussion_r786288680
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    for file in $(cat debian/patches/series); do
> +      patch -p1 < debian/patches/$file
> +    done
> +
> +    ${old.prePatch}
> +  '';
> +
> +  doCheck = false; # https://github.com/jellyfin/jellyfin-ffmpeg/issues/79

I am not overly familiar with the `ffmpeg` codebase, there are several tests failing due to these outdated reference values. Feel free to suggest any clean ways to disable just the failing tests.
