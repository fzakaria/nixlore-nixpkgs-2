From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: 3.1.2 -> 3.2.0
Date: Mon, 22 Feb 2021 00:23:40 +0000
Message-ID: <113932.rc579892053@nixpkgs.nixlore.dev>
In-Reply-To: <113932.rc579858222@nixpkgs.nixlore.dev>
References: <113932@nixpkgs.nixlore.dev> <113932.rc579858222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113932#discussion_r579892053
X-GitHub-Login: cole-h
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

Basically what @r-burns said.

(Note that -- from what I understand -- `propagatedBuildInputs` does not affect the runtime PATH of any binary; it's only for packages that include `fish` as a `buildInput`.)

I've had various TODOs regarding this whole `fish` situation on my list for months now, but haven't had the time (or, more accurately, the mental bandwidth) to dig into it.

Some slightly related discussion happened here: https://github.com/NixOS/nixpkgs/pull/92229.
