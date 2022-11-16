From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Fixes xcb error from qt, had to reenable WrapQtApps
Date: Wed, 16 Nov 2022 01:25:53 +0000
Message-ID: <200782.rc1023412317@nixpkgs.nixlore.dev>
In-Reply-To: <200782.rc1023295350@nixpkgs.nixlore.dev>
References: <200782@nixpkgs.nixlore.dev> <200782.rc1023295350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200782#discussion_r1023412317
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
> @@ -48,9 +48,11 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    qt5.wrapQtAppsHook
>    ];
>  
>    propagatedBuildInputs = with python3Packages; [
> +    libxcb
>      colorama
>      colour
>      gtk3

I tested this and it works without it under the propagatedBuildInputs, as long as we have dontWrapQtApps = false;
