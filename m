From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: Add QEMU wrapper to preserve argv[0]
Date: Thu, 28 Oct 2021 09:59:29 +0000
Message-ID: <143060.rc738234024@nixpkgs.nixlore.dev>
In-Reply-To: <143060.patch.3011531cf955@nixpkgs.nixlore.dev>
References: <143060@nixpkgs.nixlore.dev> <143060.patch.3011531cf955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143060#discussion_r738234024
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.c b/pkgs/applications/virtualization/qemu/binfmt-p-wrapper.c
> @@ -0,0 +1,67 @@
> [...]
> +				new_argv_alloc = new_argc;
> +				new_argv = (char**)realloc(new_argv, (new_argv_alloc + 1) * sizeof(void*));
> +			}
> +
> +			new_argv[new_argc++] = "-E";
> +			new_argv[new_argc++] = *cur;
> +		} else {
> +			*environ_shift = *cur;

Seem we are now allowed to modify the memory pointed by `environ`.

See [POSIX Spec](https://pubs.opengroup.org/onlinepubs/9699919799/functions/environ.html),
> Any application that directly modifies the pointers to which the environ variable points has undefined behavior.

We could allocate a new array of pointers and simply copy the pointer around.
