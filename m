From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel: PATH differs between ctx.actions.run and ctx.actions.run_shell
Date: Wed, 17 Nov 2021 14:22:59 +0000
Message-ID: <94222.c971629073@nixpkgs.nixlore.dev>
In-Reply-To: <94222@nixpkgs.nixlore.dev>
References: <94222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94222#issuecomment-971629073
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another way to fix the changing `PATH` issue affecting cache usage is to use `--incompatible_strict_action_env`, and this is the way that I have seen work well.

Agreed, generally I'd recommend setting this flag. AFAIK there are some cases where it can cause issues (https://github.com/bazelbuild/bazel/issues/7026), so it may not be compatible with all use-cases. But, it has worked well in the cases where I used it as well.

It's worth pointing out that in this case changes to `--action_env` env-vars still invalidate cached actions with `use_default_action_env=True` (as is to be expected). So, there is still a benefit to keeping `use_default_action_env=False` from a caching perspective.
