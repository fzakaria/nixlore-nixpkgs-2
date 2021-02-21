From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: 3.1.2 -> 3.2.0
Date: Sun, 21 Feb 2021 21:10:24 +0000
Message-ID: <113932.rc579866350@nixpkgs.nixlore.dev>
In-Reply-To: <113932.rc579858222@nixpkgs.nixlore.dev>
References: <113932@nixpkgs.nixlore.dev> <113932.rc579858222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113932#discussion_r579866350
X-GitHub-Login: r-burns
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

I'm just guessing, but I think referring to the absolute paths is more pure. If you built an environment with multiple packages depending on different versions of coreutils, they might pick up the wrong ones if they just pick up the first one that's available on the PATH. Setting the absolute paths here ensures they always refer to the build input coreutils at runtime.
