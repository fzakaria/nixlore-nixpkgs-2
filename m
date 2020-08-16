From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smimesign: 0.0.13 -> 0.1.0
Date: Sun, 16 Aug 2020 12:58:52 +0000
Message-ID: <95468.rc471110178@nixpkgs.nixlore.dev>
In-Reply-To: <95468.rc471109180@nixpkgs.nixlore.dev>
References: <95468@nixpkgs.nixlore.dev> <95468.rc471109180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95468#discussion_r471110178
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/smimesign/default.nix b/pkgs/os-specific/darwin/smimesign/default.nix
> @@ -2,27 +2,24 @@
> [...]
> -
> -    homepage    = "https://github.com/github/smimesign";
> -    license     = licenses.mit;
> -    platforms   = platforms.darwin;
> +    description = "An S/MIME signing utility for macOS and Windows that is compatible with Git";
> +    homepage = "https://github.com/github/smimesign";
> +    license = licenses.mit;
> +    platforms = platforms.darwin;

`meta.platforms` is usually used to communicate the platforms intended to be supported by upstream, rather than the ones our package works on. Most packages that have platform.all probably don’t build on Windows, but they still include it to communicate that in theory the software is compatible with that platform.
