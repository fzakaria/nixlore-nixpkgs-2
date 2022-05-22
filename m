From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sun, 22 May 2022 10:50:18 +0000
Message-ID: <169296.rc878839738@nixpkgs.nixlore.dev>
In-Reply-To: <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r878839738
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
> @@ -0,0 +1,47 @@
> [...]
> +  dontWrapQtApps = args.dontWrapQtApps or true;
> +  postInstall = ''
> +    if [ ! -z "$dev" ]; then
> +      mkdir "$dev"
> +      for dir in bin libexec mkspecs
> +      do
> +        if [ -d "$out/$dir" ]; then
> +          mv "$out/$dir" "$dev/$dir"

Doesn't `moveToOutput` cover half this logic?
