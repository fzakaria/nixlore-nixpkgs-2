From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: init at 5.14.14
Date: Tue, 28 Sep 2021 07:09:34 +0000
Message-ID: <139672.rc717285871@nixpkgs.nixlore.dev>
In-Reply-To: <139672.patch.fb4c3dec25de@nixpkgs.nixlore.dev>
References: <139672@nixpkgs.nixlore.dev> <139672.patch.fb4c3dec25de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139672#discussion_r717285871
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/linux-manual/default.nix b/pkgs/data/documentation/linux-manual/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    KBUILD_BUILD_TIMESTAMP=$(stat -c %Y Makefile) \
> +    grep -F -l -Z \
> +      --exclude-dir Documentation \
> +      --exclude-dir tools \
> +      -R '/**' \
> +      | xargs -0 -n 256 -P $NIX_BUILD_CORES \
> +        $SHELL -c '{ scripts/kernel-doc -man "$@" || :; } \
> +          | scripts/split-man.pl '$mandir kernel-doc

This looks like the build step? Move it to build, and skip installPhase?
