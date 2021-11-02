From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: Add QEMU wrapper to preserve argv[0]
Date: Tue, 02 Nov 2021 10:12:33 +0000
Message-ID: <143060.rc740909486@nixpkgs.nixlore.dev>
In-Reply-To: <143060.patch.3011531cf955@nixpkgs.nixlore.dev>
References: <143060@nixpkgs.nixlore.dev> <143060.patch.3011531cf955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143060#discussion_r740909486
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.c b/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.c
> @@ -0,0 +1,91 @@
> [...]
> +
> +    size_t new_arg_start = new_argc;
> +    new_argc += argc - 3 + 2; // [ "--", full_binary_path ]
> +
> +    realloc_ptr_array(&new_argv, &new_argv_alloc, new_argc);
> +
> +    if (argc > 3) {
> +        memcpy(&new_argv[new_arg_start + 2], &argv[3], (argc - 3) * sizeof(char**));

`sizeof(char*)`, so does `malloc`
