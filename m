From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: Add QEMU wrapper to preserve argv[0]
Date: Tue, 02 Nov 2021 10:11:42 +0000
Message-ID: <143060.rc740908789@nixpkgs.nixlore.dev>
In-Reply-To: <143060.patch.3011531cf955@nixpkgs.nixlore.dev>
References: <143060@nixpkgs.nixlore.dev> <143060.patch.3011531cf955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143060#discussion_r740908789
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.c b/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.c
> @@ -0,0 +1,91 @@
> [...]
> +        *arr = (char**)realloc(*arr, (*alloc + 1) * sizeof(char**));
> +
> +        if (!*arr) {
> +            fprintf(stderr, "FATAL: Failed to realloc\n");
> +            abort();
> +        }
> +    }
> +}

The realloc things is quite complicated and messy here. The argument `alloc` is indeed "count" not "allocated", and also the alloc size should be multiples of `sizeof(char*)` not `sizeof(char**)` since `char**` is an array with elements `char*`.

Since we can know the length of new environ array is at most `len(environ)`, and the length of new argument array is at most:
```
[".../qemu-...", "-0", "argv0", "-E", "...=...", "--", "/path/to/elf", "args"]
3 + 2 * len(environ) + 2 + (argc - 3)
```
Simply `malloc` the upper bound once for both `new_environ` and `new_argv` would be enough.
