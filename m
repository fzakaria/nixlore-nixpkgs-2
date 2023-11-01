From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qutebrowser: vulkan support, et al.
Date: Wed, 01 Nov 2023 13:57:27 +0000
Message-ID: <229149.rc1378837488@nixpkgs.nixlore.dev>
In-Reply-To: <229149.rc1353084706@nixpkgs.nixlore.dev>
References: <229149@nixpkgs.nixlore.dev> <229149.rc1353084706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229149#discussion_r1378837488
X-GitHub-Login: Misterio77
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

AFAICS, this prevents qt plugins the user might be using (e.g. `libqt6gtk2`) from working, which is not very good.
