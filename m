From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinta: 2.0.1 -> 2.0.2, add translations
Date: Sun, 16 Jan 2022 18:16:43 +0000
Message-ID: <155224.rc785477682@nixpkgs.nixlore.dev>
In-Reply-To: <155224.rc785475969@nixpkgs.nixlore.dev>
References: <155224@nixpkgs.nixlore.dev> <155224.rc785475969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155224#discussion_r785477682
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
> @@ -37,35 +40,39 @@ buildDotnetModule rec {
> [...]
> -    # Rename the binary
> -    mv $out/bin/Pinta $out/bin/pinta
> +  # https://github.com/NixOS/nixpkgs/issues/38991
> +  # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
> +  LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
>  
> -    # Copy desktop icons
> -    for size in 16x16 22x22 24x24 32x32 96x96 scalable; do

Not, the icons are now installed [here](https://github.com/NixOS/nixpkgs/pull/155224/files#diff-e77b2e0a14c230e5341467fce27888c5f0481c71bce22f9dbc0f0e0957378225R71-R75).
