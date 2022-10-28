From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Fri, 28 Oct 2022 15:04:28 +0000
Message-ID: <197547.c1295111016@nixpkgs.nixlore.dev>
In-Reply-To: <197547@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#issuecomment-1295111016
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was blurring things together, let me separate them.

Re `class`, I think this is a good idea, but it doesn't really make sense to pass it in `specialArgs`. It's not (just) an argument passed to each module, it's a change to how modules are interpreted, so it should be a top-level argument to `evalModules` (with `null` default), and if it is set it can be passed to each module as well if desired.

My real objection, and the lack of modularity, is in hard-coding the `m.${classModules}.default` lookup. This is setting opinionated policy rather than providing composable mechanism, ironically enough a policy that you just [disagreed with](https://github.com/hercules-ci/flake-parts/pull/61#issuecomment-1294954964) in one particular instance, and becomes a piece of magic that cannot be overridden nor inferred from the usage site. I still think the right way to handle this is with a `map` in the end-user's invocation, but it certainly doesn't need to be in a core agnostic component like the module system; e.g. we could have the `map` I suggested inside `flake-parts.lib.evalFlakeModule`
