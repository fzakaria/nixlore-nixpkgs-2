From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: 2.20.0 -> 3.1.0
Date: Wed, 22 Feb 2023 17:44:20 +0000
Message-ID: <215429.rc1114711846@nixpkgs.nixlore.dev>
In-Reply-To: <215429.patch.2c7af9556717@nixpkgs.nixlore.dev>
References: <215429@nixpkgs.nixlore.dev> <215429.patch.2c7af9556717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215429#discussion_r1114711846
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pre-commit/default.nix b/pkgs/tools/misc/pre-commit/default.nix
> @@ -84,6 +80,9 @@ buildPythonPackage rec {
>             GIT_AUTHOR_EMAIL=test@example.com GIT_COMMITTER_EMAIL=test@example.com \
>             VIRTUALENV_NO_DOWNLOAD=1 PRE_COMMIT_NO_CONCURRENCY=1 LANG=en_US.UTF-8
>  
> +    # Disable outline atomics for rust tests on aarch64-linux.
> +    export RUSTFLAGS="-Ctarget-feature=-outline-atomics"

OK, now that I know why  this is here, I have a different suggestion:

```nix
preCheck = lib.optionals (!(stdenv.isLinux && stdenv.isAarch64))
  ''
    export RUSTFLAGS="-Ctarget-feature=-outline-atomics"
  ''
  + ''
    export GIT_AUTHOR_NAME=test GIT_COMMITTER_NAME=test \
           GIT_AUTHOR_EMAIL=test@example.com GIT_COMMITTER_EMAIL=test@example.com \
           VIRTUALENV_NO_DOWNLOAD=1 PRE_COMMIT_NO_CONCURRENCY=1 LANG=en_US.UTF-8

    git init -b master
[…]
```

That way the code is self-documenting, and the variable only gets set when it’s actually needed.
