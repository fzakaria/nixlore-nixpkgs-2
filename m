From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qutebrowser: vulkan support, et al.
Date: Mon, 06 Nov 2023 02:10:00 +0000
Message-ID: <229149.rc1382720137@nixpkgs.nixlore.dev>
In-Reply-To: <229149.rc1353084706@nixpkgs.nixlore.dev>
References: <229149@nixpkgs.nixlore.dev> <229149.rc1353084706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229149#discussion_r1382720137
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -101,7 +101,8 @@ python3.pkgs.buildPythonApplication {
>    in
>      ''
>      makeWrapperArgs+=(
> -      "''${gappsWrapperArgs[@]}"
> +      # exclusively use values from wrapper
> +      --unset QT_PLUGIN_PATH

This also seem to break my fcitx5 IME for qutebrowser for me...

I'm not experiencing the "app will not launch" issue when I remove this, so I'm not exactly sure what it is you're seeing, but perhaps we can come up with some other solution here that doesn't hinder people from being able to type in qutebrowser?
