From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperjam: init at 1.2
Date: Sat, 18 Feb 2023 09:54:14 +0000
Message-ID: <216782.rc1110974905@nixpkgs.nixlore.dev>
In-Reply-To: <216782.rc1110534105@nixpkgs.nixlore.dev>
References: <216782@nixpkgs.nixlore.dev> <216782.rc1110534105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216782#discussion_r1110974905
X-GitHub-Login: vojta001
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

I feel like it better represents the intent, `PREFIX` saying _don't put it under `/usr` but straight under `/`_ and `DESTDIR` saying _do a "chroot" to `$out` during install_, but if you prefer brevity, I'll change it.
