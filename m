From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.7.5 -> 2.8.0
Date: Sat, 26 Jun 2021 17:17:36 +0000
Message-ID: <128219.rc659194368@nixpkgs.nixlore.dev>
In-Reply-To: <128219.patch.0d509d366d4f@nixpkgs.nixlore.dev>
References: <128219@nixpkgs.nixlore.dev> <128219.patch.0d509d366d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128219#discussion_r659194368
X-GitHub-Login: ilya-fedin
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

That looks like you need to add libXi
