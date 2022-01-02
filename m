From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: Omit `--adapter` from invocations if `null` supplied
Date: Sun, 02 Jan 2022 19:21:40 +0000
Message-ID: <153147.c1003762639@nixpkgs.nixlore.dev>
In-Reply-To: <153147@nixpkgs.nixlore.dev>
References: <153147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153147#issuecomment-1003762639
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should omit --adapter altogether when caddyfile is the adapter since that is the implied adapter to use when one is not specified.

Hmm, not sure I agree with you on that one. IMO it seems a bit surprising to specify a non-null value for `adapter` and not have it used at invocation time, and my read is that the behaviour isn't "use `caddyfile` when none is specified" but "use `caddyfile` when none is specified _and_ the config filename starts with `Caddyfile`".

One other thing that occurred to me (but clearly not in scope for this PR) is that it would be nice if `config` allowed you to in-line JSON, particularly since you can then use `builtins.toJSON` to define it as a nix expression without the user needing to explicitly write to disk. I think the right way to do this would be to 

1. change the filename written by nix to something neutral that does not start with `Caddyfile` (so that it isn't parsed as a Caddyfile by default if `adapter` is null)
2. change the code to accept either `"caddyfile"` or `null` adapters in conjunction with `config`.

Changing the default `adapter` to `null` would then be a breaking change for anyone in-lining a Caddyfile-formatted config as `config`, and probably isn't worth it, but could be considered separately.
