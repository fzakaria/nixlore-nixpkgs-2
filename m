From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sun, 14 Nov 2021 22:31:42 +0000
Message-ID: <131891.rc748920133@nixpkgs.nixlore.dev>
In-Reply-To: <131891.patch.850fc57f56d9@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.patch.850fc57f56d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r748920133
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -80,7 +86,7 @@ mkYarnPackage rec {
>      # executable wrapper
>      makeWrapper '${electron_exec}' "$out/bin/${executableName}" \
>        --add-flags "$out/share/element/electron${lib.optionalString useWayland " --enable-features=UseOzonePlatform --ozone-platform=wayland"}"
> -  '';
> +  '' + lib.optionalString stdenv.isDarwin darwinApplicationCmds + darwinIconCmds;

As been already pointed out, this should become a setup hook. It should be easy to implement, and will make things more consistent with how we normally do such things.
