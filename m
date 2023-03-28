From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanovna-saver: 0.5.4 -> 0.6.0
Date: Tue, 28 Mar 2023 20:57:20 +0000
Message-ID: <223068.rc1151144551@nixpkgs.nixlore.dev>
In-Reply-To: <223068.patch.2cfc128ca307@nixpkgs.nixlore.dev>
References: <223068@nixpkgs.nixlore.dev> <223068.patch.2cfc128ca307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223068#discussion_r1151144551
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nanovna-saver/default.nix b/pkgs/applications/science/electronics/nanovna-saver/default.nix
> @@ -1,41 +1,38 @@
> [...]
>      cython
>      scipy
> -    pyqt5
> +    pyqt6
>      pyserial
>      numpy
> +    setuptools
> +    setuptools_scm

For some reason, this input causes `nixpkgs-review` to fail during evaluation (`x86_64-linux`):
```
$ nixpkgs-review pr 223068
[...]
error: undefined variable 'setuptools_scm'
```
Would you mind investigating this? Perhaps it is due to a recent change on master. Or perhaps I'm doing something wrong here, but I can't think of anything that would cause a simple nixpkgs-review invocation to fail.
