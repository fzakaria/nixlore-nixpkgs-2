From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sat, 11 May 2024 00:16:13 +0000
Message-ID: <143820.rc1597311196@nixpkgs.nixlore.dev>
In-Reply-To: <143820.r2050973030@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev> <143820.r2050973030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1597311196
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/jscall.c b/pkgs/stdenv/generic/jscall.c
> @@ -0,0 +1,224 @@
> [...]
> +    struct stat st;
> +    if (stat(argv[1], &st)) {
> +        perror("stat() jobserver pipe");
> +        return 1;
> +    }
> +
> +    unsigned token_limit;
> +    if (sscanf(argv[2], "%u%c", &token_limit, (char*) &token_limit) != 1) {

another instance of the `%u%c` pattern i am confused by
