From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.7.5 -> 2.8.0
Date: Sat, 26 Jun 2021 19:15:09 +0000
Message-ID: <128219.rc659213549@nixpkgs.nixlore.dev>
In-Reply-To: <128219.rc659194368@nixpkgs.nixlore.dev>
References: <128219@nixpkgs.nixlore.dev> <128219.rc659194368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128219#discussion_r659213549
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix
> @@ -1,30 +1,42 @@
> [...]
> +    rev = "f03ef05abf665437649a4f71886db1343590e862";
> +    sha256 = "0s6ajw52b95lcq4mn6lv8gj6lhv62bvwjh43w7az2k5pbm14v7vv";
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    # Our libXtst seems broken:
> +    # /nix/store/rd3swxwmzjgjvwhz8svyc8ghc0brq293-libXtst-1.2.3/include/X11/extensions/XTest.h:32:10: fatal error: X11/extensions/XInput.h: No such file or directory

Yes, `xorg.libXi.dev` provides the necessary header but I doubted that it'll get picked up automatically (requires the correct include path). However, I did just look into `xtst.pc` and it contains `Requires.private: x11 xext xextproto xi` (my bad :o) so it should actually work, I think (my pkg-config knowledge is pretty limited). I thought it was broken because `libXtst` should handle propagated dependencies but I forgot that `tg_owt` uses static linking (which I'm not used to) and `libXi` is only required because of that.
