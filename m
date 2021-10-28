From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: Add QEMU wrapper to preserve argv[0]
Date: Thu, 28 Oct 2021 10:09:14 +0000
Message-ID: <143060.rc738241202@nixpkgs.nixlore.dev>
In-Reply-To: <143060.patch.3011531cf955@nixpkgs.nixlore.dev>
References: <143060@nixpkgs.nixlore.dev> <143060.patch.3011531cf955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143060#discussion_r738241202
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.c b/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.c
> @@ -0,0 +1,67 @@
> [...]
> +
> +	if (new_argc > new_argv_alloc) {
> +		new_argv_alloc = new_argc;
> +		new_argv = (char**)realloc(new_argv, (new_argv_alloc + 1) * sizeof(void*));
> +	}
> +
> +	if (argc > 3) {
> +		memcpy(&new_argv[new_arg_start + 1], &argv[3], (argc - 3) * sizeof(void*));

Need a `--` between QEMU arguments and the cmdline, or it will run into issue when the program name itself has a `-` prefix.

`qemu-riscv64 -0 foo -E env=var --this-is-the-program-name` -> unknown option
`qemu-riscv64 -0 foo -E env=var -- --this-is-the-program-name` -> works
