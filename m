From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: init at 5.14.14
Date: Tue, 28 Sep 2021 08:23:44 +0000
Message-ID: <139672.rc717342134@nixpkgs.nixlore.dev>
In-Reply-To: <139672.rc717284868@nixpkgs.nixlore.dev>
References: <139672@nixpkgs.nixlore.dev> <139672.rc717284868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139672#discussion_r717342134
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/linux-manual/default.nix b/pkgs/data/documentation/linux-manual/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      --exclude-dir Documentation \
> +      --exclude-dir tools \
> +      -R '/**' \
> +      | xargs -0 -n 256 -P $NIX_BUILD_CORES \
> +        $SHELL -c '{ scripts/kernel-doc -man "$@" || :; } \
> +          | scripts/split-man.pl '$mandir kernel-doc
> +
> +    test -f $mandir/kmalloc.9

I considered performing this check in the `installCheckPhase`, but according to the nixpkgs manual, tests are never run for cross builds because they usually require native code execution. Since this check does not and is sensible to run even for cross builds, I think that `installPhase` is a better place for it.
