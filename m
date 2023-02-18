From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperjam: init at 1.2
Date: Sat, 18 Feb 2023 09:51:01 +0000
Message-ID: <216782.rc1110974572@nixpkgs.nixlore.dev>
In-Reply-To: <216782.rc1110534712@nixpkgs.nixlore.dev>
References: <216782@nixpkgs.nixlore.dev> <216782.rc1110534712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216782#discussion_r1110974572
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/paperjam/default.nix b/pkgs/applications/misc/paperjam/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  makeFlags = [
> +    "DESTDIR=$(out)"
> +    "PREFIX=/"
> +    # prevent real build date which is impure
> +    "BUILD_DATE=\\<unknown\\>"
> +    "BUILD_COMMIT=${finalAttrs.src.rev}"

As the comment states, `BUILD_DATE` is. `BUILD_COMMIT` is just a convenience thing for the output of `paperjam --version`.
