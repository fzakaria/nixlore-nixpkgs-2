From: "Silic0nS0ldier" <Silic0nS0ldier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel: PATH differs between ctx.actions.run and ctx.actions.run_shell
Date: Wed, 17 Jan 2024 02:25:15 +0000
Message-ID: <94222.c1894833747@nixpkgs.nixlore.dev>
In-Reply-To: <94222@nixpkgs.nixlore.dev>
References: <94222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94222#issuecomment-1894833747
X-GitHub-Login: Silic0nS0ldier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are 2 things which may be leading to this issue.

1. `execlp()`, `execvp()`, and `execvpe()` have a OS-specified default for `PATH` (usually `/bin:/usr/bin`). [See the docs.](https://linux.die.net/man/3/execvp#:~:text=If%20this%20variable%20isn%27t%20defined%2C%20the%20path%20list%20defaults%20to%20the%20current%20directory%20followed%20by%20the%20list%20of%20directories%20returned%20by%20confstr(_CS_PATH).%20(This%20confstr(3)%20call%20typically%20returns%20the%20value%20%22/bin%3A/usr/bin%22.))
2. Bash (and other shells) have a default value for `PATH` (not this is not actually an environment variable, just a shell variable). For Bash 5.2 this is `/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin:.` https://github.com/bminor/bash/blob/4b0f8ba28449c60d6b3436d0c98b14e016b232c2/config-top.h#L66

These defaults can be avoided with `PATH=""`. Best I can tell, this cannot be added to actions with `use_default_action_env=False` (the default) globally (`--action_env` is ignored). `env = { "PATH": "" }` has to be added manually to every affected action.
