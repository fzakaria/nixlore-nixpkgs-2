From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 17 Oct 2023 18:39:58 +0000
Message-ID: <256230.rc1362605998@nixpkgs.nixlore.dev>
In-Reply-To: <256230.patch.6a0f2aedc14d@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.patch.6a0f2aedc14d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1362605998
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/main.py b/pkgs/by-name/ni/nix-required-mounts/main.py
> @@ -0,0 +1,121 @@
> [...]
> +
> +    if not Path(drv_path).exists():
> +        print(
> +            f"[E] {drv_path} doesn't exist."
> +            " This may happen with the remote builds."
> +            " Exiting the hook",
> +            file=stderr,
> +        )

When using remote builds, the `.drv` apparently isn't available on the remote builder by the time when the pre-build-hook executes.

Thoughts?
