From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperjam: init at 1.2
Date: Sat, 18 Feb 2023 09:48:11 +0000
Message-ID: <216782.rc1110972720@nixpkgs.nixlore.dev>
In-Reply-To: <216782.rc1110534006@nixpkgs.nixlore.dev>
References: <216782@nixpkgs.nixlore.dev> <216782.rc1110534006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216782#discussion_r1110972720
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/paperjam/default.nix b/pkgs/applications/misc/paperjam/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    asciidoc
> +  ];
> +
> +  makeFlags = [
> +    "DESTDIR=$(out)"
> +    "PREFIX=/"
> +    # prevent real build date which is impure
> +    "BUILD_DATE=\\<unknown\\>"

It is only used in the output of `paperjam --version` and I feel like it expresses the intent better. The build date has no real relation to the epoch, I could as well claim it was `sometime in the past` or `0001-01-01` all being either false or useless.
