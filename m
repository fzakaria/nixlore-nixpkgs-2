From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qutebrowser: vulkan support, et al.
Date: Tue, 10 Oct 2023 18:27:42 +0000
Message-ID: <229149.rc1353100140@nixpkgs.nixlore.dev>
In-Reply-To: <229149.rc1353084706@nixpkgs.nixlore.dev>
References: <229149@nixpkgs.nixlore.dev> <229149.rc1353084706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229149#discussion_r1353100140
X-GitHub-Login: nrdxp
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

If the user has this variable set to an incorrect value, say to qt5 libs, the app will not launch. The wrapper sets this var itself to the correct value, and so unsetting first ensures it can never be incorrect.
