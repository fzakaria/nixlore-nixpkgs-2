From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-nine-standalone: init at 0.9
Date: Fri, 17 Mar 2023 10:54:31 +0000
Message-ID: <220853.rc1140081733@nixpkgs.nixlore.dev>
In-Reply-To: <220853@nixpkgs.nixlore.dev>
References: <220853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220853#discussion_r1140081733
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/wine-nine-standalone/setup_nine.sh b/pkgs/misc/wine-nine-standalone/setup_nine.sh
> @@ -0,0 +1,130 @@
> [...]
> +
> +wine=$wine_path/wine64
> +if [[ -x "$wine" ]]; then
> +    found_wine=true
> +    nine=$nine64
> +    common_setup
> +    $action
> +fi

One small problem I can see here is that in the 32 bit version of the wrapper, `$nine64` is actually going to point to the 32 bit version. This means that if you somehow end up with the 32 bit wrapper and wineWoW in your environment, you would install 32 bit Nine to the 64 bit path in the prefix. Pure 64 bit builds of Wine would probably fail to run ninewinecfg so it's not really a problem there.

Do we care?
