From: "krobelus" <krobelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: 3.1.2 -> 3.2.0
Date: Sun, 21 Feb 2021 20:07:44 +0000
Message-ID: <113932.rc579858222@nixpkgs.nixlore.dev>
In-Reply-To: <113932.patch.641a8c02dad8@nixpkgs.nixlore.dev>
References: <113932@nixpkgs.nixlore.dev> <113932.patch.641a8c02dad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113932#discussion_r579858222
X-GitHub-Login: krobelus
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

Not really related to your changes but.. I've been wondering why these are necessary. Are binaries like `uname` not in PATH?

Also some of these substitutions are likely out of date.
The "awk" substitution below is missing at least `share/functions/__fish_complete_wireshark.fish`.
You should probably add some checks that fail when new uses of sed and friends are added.

Also it seems strange that you don't change the path of coreutils' `seq` which is used quite a lot in completions.
