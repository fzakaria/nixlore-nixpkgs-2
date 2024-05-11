From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sat, 11 May 2024 16:24:55 +0000
Message-ID: <143820.rc1597473570@nixpkgs.nixlore.dev>
In-Reply-To: <143820.rc1597311514@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev> <143820.rc1597311514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1597473570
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

the socket cannot truly vanish as long as it's mounted, and it being unmounted from within the sandbox during the lifetime of the sandbox is not something we had considered as an error case worth worrying about. nix itself would not do this, processes inside the sandbox would need to escalate privileges, and there should be no other way to delete the thing.
