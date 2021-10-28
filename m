From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: Add QEMU wrapper to preserve argv[0]
Date: Thu, 28 Oct 2021 09:53:39 +0000
Message-ID: <143060.rc738229587@nixpkgs.nixlore.dev>
In-Reply-To: <143060.patch.3011531cf955@nixpkgs.nixlore.dev>
References: <143060@nixpkgs.nixlore.dev> <143060.patch.3011531cf955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143060#discussion_r738229587
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.c b/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.c
> @@ -0,0 +1,67 @@
> [...]
> +		fprintf(stderr, "%s: This should be run as the binfmt interpreter with the P flag\n", argv[0]);
> +		fprintf(stderr, "%s: My preconfigured qemu-user binary: %s\n", argv[0], TARGET_QEMU);
> +		return 1;
> +	}
> +
> +	size_t new_argc = 3;
> +	size_t new_argv_alloc = argc + 10; // 2 for -0 argv0, rest for potential -E LD_ args
> +	char **new_argv = (char**)malloc((new_argv_alloc + 1) * sizeof(void*));

Explicit NULL check?
