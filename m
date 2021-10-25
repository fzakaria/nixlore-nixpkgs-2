From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: init at 5.14.14
Date: Mon, 25 Oct 2021 08:26:23 +0000
Message-ID: <139672.rc735368499@nixpkgs.nixlore.dev>
In-Reply-To: <139672.rc717285871@nixpkgs.nixlore.dev>
References: <139672@nixpkgs.nixlore.dev> <139672.rc717285871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139672#discussion_r735368499
X-GitHub-Login: SuperSandro2000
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

> I considered putting this in the buildPhase, but I feel like installPhase is a better fit since I would not expect a pure build job to write to $out.

That is not the main concerne. Some hooks expect files to be present and if they are generated later they might be missed but man pages are very simple and get compressed very late.
