From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Hare programming language: init
Date: Sun, 01 May 2022 16:49:01 +0000
Message-ID: <170359.rc862497809@nixpkgs.nixlore.dev>
In-Reply-To: <170359.patch.9ded9f110028@nixpkgs.nixlore.dev>
References: <170359@nixpkgs.nixlore.dev> <170359.patch.9ded9f110028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170359#discussion_r862497809
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hare/harec.nix b/pkgs/development/compilers/hare/harec.nix
> @@ -0,0 +1,44 @@
> [...]
> +    homepage = "http://harelang.org/";
> +    description = "Bootstrapping Hare compiler written in C for POSIX systems";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ AndersonTorres ];
> +    platforms = with platforms; unix;
> +    # The upstream developers do not like proprietary operating systems;
> +    # therefore this should be "broken" in Darwin for almost ever...
> +    broken = stdenv.isDarwin;

This isn't broken, it's unsupported.  So `meta.platforms` should be refined from "unix" to the specific platforms upstream supports:

```nix
with platforms; intersectLists (freebsd ++ linux) (aarch64 ++ x86_64 ++ riscv64)
```
