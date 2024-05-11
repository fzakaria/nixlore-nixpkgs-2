From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sat, 11 May 2024 13:01:04 +0000
Message-ID: <143820.rc1597445426@nixpkgs.nixlore.dev>
In-Reply-To: <143820.rc1597311514@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev> <143820.rc1597311514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1597445426
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/jscall.c b/pkgs/stdenv/generic/jscall.c
> @@ -0,0 +1,224 @@
> [...]
> +    }
> +    shift_once(def_args + def_args_length);
> +
> +    char** args = def_args + def_args_length;
> +
> +    struct stat st;
> +    if (stat(argv[1], &st)) {
> +        perror("stat() jobserver pipe");

it should always exist if `jscall` is run, and `runInJobserver` in stdenv checks for this first. the jobserver file not existing is a configuration error, while the jobserver file not being openable could be caused by other things (like the jobserver process being restarted). we must've though that the configuration error is sufficiently dire to fail the entire build while the others should only be transient
