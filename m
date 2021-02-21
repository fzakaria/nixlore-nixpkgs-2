From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: 3.1.2 -> 3.2.0
Date: Sun, 21 Feb 2021 20:36:26 +0000
Message-ID: <113932.rc579861878@nixpkgs.nixlore.dev>
In-Reply-To: <113932.rc579858222@nixpkgs.nixlore.dev>
References: <113932@nixpkgs.nixlore.dev> <113932.rc579858222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113932#discussion_r579861878
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -179,13 +179,8 @@ let
> [...]
> -             "$out/share/fish/functions/type.fish"
>        sed -e "s|\|cut|\|${coreutils}/bin/cut|"             \
>            -i "$out/share/fish/functions/fish_prompt.fish"
> -      sed -e "s|gettext |${gettext}/bin/gettext |"         \
> -          -e "s|which |${which}/bin/which |"               \
> -          -i "$out/share/fish/functions/_.fish"
>        sed -e "s|uname|${coreutils}/bin/uname|"             \
>            -i "$out/share/fish/functions/__fish_pwd.fish"   \

Thanks for your comment! I guess you're right for `coreutils` binaries as the package is part of the `propagatedBuildInputs`. On these grounds, patching `uname`, `seq`, etc. seems superfluous. Maybe @cole-h can shed some light on this.
