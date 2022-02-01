From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules: Secrets provided in arguments are exposed to unprivileged users
Date: Tue, 01 Feb 2022 03:43:11 +0000
Message-ID: <156400.c1026449710@nixpkgs.nixlore.dev>
In-Reply-To: <156400@nixpkgs.nixlore.dev>
References: <156400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156400#issuecomment-1026449710
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does the act of just setting the secret variable reveal what it is?

No, since `export` doesn't launch a separate process - variables are only leaked if they are passed as arguments to an actual application executed by the kernel, not when bash modifies its own model of what the environment contains. This is also why `printf` and heredocs are *usually* fine - these are all built-in bash functionality that look a little suspect, but they do not actually launch separate processes, and therefore do not reveal their arguments via the kernel.

Note that this isn't true for all shells. busybox' ash for example implements `printf` as a separate binary. `export` specifically can probably not be implemented as an external binary though, so that one should always be safe.

This does also mean it's not a shell-exclusive issue though, secrets are also revealed when passed as variables to `os.execv` or `subprocess.call` in python, or similar library functions in other languages.

For reference, when exporting secrets in an interactive shell (i.e., by typing it manually into a terminal), those are logged to the user's bash history, which might also not be intended. This isn't an issue for the non-interactive shells this issue is about, though.
