From: "Alper-Celik" <Alper-Celik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-desktop: add missing gsettings schemas on kaccess
Date: Fri, 11 Aug 2023 13:54:17 +0000
Message-ID: <243088.rc1291370087@nixpkgs.nixlore.dev>
In-Reply-To: <243088.rc1291033398@nixpkgs.nixlore.dev>
References: <243088@nixpkgs.nixlore.dev> <243088.rc1291033398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243088#discussion_r1291370087
X-GitHub-Login: Alper-Celik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-desktop/default.nix b/pkgs/desktops/plasma-5/plasma-desktop/default.nix
> @@ -122,19 +129,29 @@ mkDerivation {
> [...]
> +
> +  dontWrapQtApps = true;
> +  postFixup = ''
> +    for program in $out/libexec/*; do
> +      wrapQtApp "$program"
> +    done
> +
> +    for program in $out/bin/*; do

i was doing like that to prevent system settings from wrapped with wrapped gsetting because it affects `kcm_access` when used on system setting

and this could have caused to miss regression on `kcm_access` gsettings patch

but this isnt big deal because we can test in `kcmshell` too. so now i changed it to use `qtWrapperArgs`
