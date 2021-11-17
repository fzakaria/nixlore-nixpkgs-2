From: "gergelyfabian" <gergelyfabian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel: PATH differs between ctx.actions.run and ctx.actions.run_shell
Date: Wed, 17 Nov 2021 10:29:49 +0000
Message-ID: <94222.c971443279@nixpkgs.nixlore.dev>
In-Reply-To: <94222@nixpkgs.nixlore.dev>
References: <94222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94222#issuecomment-971443279
X-GitHub-Login: gergelyfabian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In our case, we had an implementation of the following rule:

https://github.com/lucidsoftware/rules_play_routes/blob/9e425415f60035fd23ec3b275d94d33208d1796e/play-routes/play-routes.bzl#L50-L62

This rule uses `run()` instead of `run_shell()`, but it does not have access to shell environment (I guess this is expected, but only made evident when using Nix).
There is a parameter for `run()`, called `use_default_shell_env` that you can set to `True`:

https://docs.bazel.build/versions/main/skylark/lib/actions.html#run

Once this is True, Nix doesn't experience the reported problem any more. I guess any rule implementations, that use `run()` and also depend on the shell environment should set this option.
