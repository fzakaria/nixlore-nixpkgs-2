From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] public-inbox: 1.8.0 -> 1.9.0
Date: Sun, 04 Jun 2023 22:34:17 +0000
Message-ID: <207879.rc1217221796@nixpkgs.nixlore.dev>
In-Reply-To: <207879.rc1217177585@nixpkgs.nixlore.dev>
References: <207879@nixpkgs.nixlore.dev> <207879.rc1217177585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207879#discussion_r1217221796
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/public-inbox/default.nix b/pkgs/servers/mail/public-inbox/default.nix
> @@ -137,12 +149,14 @@ buildPerlPackage rec {
> [...]
> -          git
> -          /* for InlineC */
> -          gnumake
> -          stdenv.cc.cc
> -        ]}
> +        wrapProgram $prog \
> +            --set NIX_CFLAGS_COMPILE_${stdenv.cc.suffixSalt} -I${lib.getDev libxcrypt}/include \
> +            --prefix PATH : ${lib.makeBinPath [

I don't know what to tell you apart from that I disagree (it doesn't make any sense to format shell code differently depending on whether it's in a Nix string vs a file of its own), and the documentation doesn't clarify.  We have plenty of examples of both.
