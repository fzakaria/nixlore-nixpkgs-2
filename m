From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Sun, 16 May 2021 18:37:30 +0000
Message-ID: <121546.rc633123853@nixpkgs.nixlore.dev>
In-Reply-To: <121546.rc633009379@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev> <121546.rc633009379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#discussion_r633123853
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
> @@ -1,91 +1,84 @@
> [...]
>  
> -  # TODO: Probably this hase to be tidied up..
> -  # make install requires beeing. disabling the root checks
> -  # dosen't work. Copying the files manually which can be found
> -  # in ubuntu -dev -classic, -example packages:
> -  # maybe some of those files can be removed again
> -  installPhase = "cp -r gen/firebird $out";
> +    configureFlags = base.configureFlags ++ [ "--with-system-icu" ];

To clarify my intention: I'd have built Firebird 2.5.9 with vendored icu if my attempt was successful. As I failed to make it work. I'm leaving this possibility open. Making FB 2.5 available with system icu only (until solution is found).

This PR shouldn't be blocked from being merged because that would mean making FB 2.5 (system ICU), FB 3, FB 4 (x86_64, aarch64) unavailable until the solution for embedded ICU is known.

Btw, thanks for reviewing the PR. Your review was helpful and appreciated, I have learned some interesting bits. :-)
