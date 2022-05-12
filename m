From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Thu, 12 May 2022 12:10:10 +0000
Message-ID: <172583.c1124913020@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124913020
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a *lot* of complexity for something which I'm not even sure might help. Wrappers should be tested, and errors caught then. For mass migrations, switching to wordexp won't make existing shell expressions invalid.

If you really want to check shell syntax, something like `bash -nc "exp=($exp)"` might do.

On another note, we'd probably also need to support something like `--run`, maybe using `system` calls. Those could be validated with `bash -nc "$cmd"`.

`system` calls run in child processes so we couldn't do e.g. `--run 'export FOO=$(bar)'` anymore. That might be a problem.
