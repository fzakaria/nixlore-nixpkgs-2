From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperjam: init at 1.2
Date: Sat, 18 Feb 2023 11:05:52 +0000
Message-ID: <216782.rc1110982750@nixpkgs.nixlore.dev>
In-Reply-To: <216782.rc1110534105@nixpkgs.nixlore.dev>
References: <216782@nixpkgs.nixlore.dev> <216782.rc1110534105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216782#discussion_r1110982750
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/paperjam/default.nix b/pkgs/applications/misc/paperjam/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    qpdf
> +    libpaper
> +    asciidoc
> +  ];
> +
> +  makeFlags = [
> +    "DESTDIR=$(out)"
> +    "PREFIX=/"

In Nixpkgs we don't use `DESTDIR`.

`DESTDIR` exists primarily for "targz compressers" used by other distros. With it, the Makefile compiles the project as if it would be installed under `PREFIX` (including possible hardcoded relationships like the place of libraries and configfiles), but throws the files in a DESTDIR so that the distro packagers can post-process it (including metadata, rpm style).

This is called __the poor boi's chroot__. (as you said)

However `nix` installs its things directly in the filesystem (under `/nix/store/<hash>-...`). We don't targz things.

Therefore, using `DESTDIR` here is not only superfluous, it is fundamentally wrong.
