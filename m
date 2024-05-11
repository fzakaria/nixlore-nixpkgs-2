From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sat, 11 May 2024 16:19:16 +0000
Message-ID: <143820.rc1597472930@nixpkgs.nixlore.dev>
In-Reply-To: <143820.rc1597311514@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev> <143820.rc1597311514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1597472930
X-GitHub-Login: lf-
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

technically this could race if the socket vanishes in the meantime; I'm not awake enough at the moment to be certain of whether the umount would cause that symptom.
