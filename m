From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: 2.20.0 -> 3.1.0
Date: Tue, 21 Feb 2023 22:08:05 +0000
Message-ID: <215429.rc1113618170@nixpkgs.nixlore.dev>
In-Reply-To: <215429.patch.2c7af9556717@nixpkgs.nixlore.dev>
References: <215429@nixpkgs.nixlore.dev> <215429.patch.2c7af9556717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215429#discussion_r1113618170
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pre-commit/default.nix b/pkgs/tools/misc/pre-commit/default.nix
> @@ -82,7 +78,8 @@ buildPythonPackage rec {
>    preCheck = ''
>      export GIT_AUTHOR_NAME=test GIT_COMMITTER_NAME=test \
>             GIT_AUTHOR_EMAIL=test@example.com GIT_COMMITTER_EMAIL=test@example.com \
> -           VIRTUALENV_NO_DOWNLOAD=1 PRE_COMMIT_NO_CONCURRENCY=1 LANG=en_US.UTF-8
> +           VIRTUALENV_NO_DOWNLOAD=1 PRE_COMMIT_NO_CONCURRENCY=1 LANG=en_US.UTF-8 \
> +           RUSTFLAGS="-Ctarget-feature=-outline-atomics"

It’s not clear to me why the `RUSTFLAGS` part was added. I would either add a comment or add an explanation to the body of the commit message.
