From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: fixup awk references
Date: Sun, 05 Jul 2020 10:50:51 +0000
Message-ID: <92229.rc449863170@nixpkgs.nixlore.dev>
In-Reply-To: <92229.rc449821567@nixpkgs.nixlore.dev>
References: <92229@nixpkgs.nixlore.dev> <92229.rc449821567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92229#discussion_r449863170
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -165,6 +166,8 @@ let
>            -i $out/share/fish/functions/{__fish_config_interactive.fish,fish_config.fish,fish_update_completions.fish}
>        sed -i "s|/usr/local/sbin /sbin /usr/sbin||"         \
>               $out/share/fish/completions/{sudo.fish,doas.fish}
> +      sed -e "s| awk | ${gawk}/bin/awk |" \

Should not be necessary, I agree. I mostly went with the style of the other `sed` commands, which explicitly add `-e` as well (and only one of them actually uses several expressions).
