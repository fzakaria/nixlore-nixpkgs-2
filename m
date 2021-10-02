From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Sat, 02 Oct 2021 23:47:31 +0000
Message-ID: <136909.c932835075@nixpkgs.nixlore.dev>
In-Reply-To: <136909@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#issuecomment-932835075
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is closer to being exhaustive now. I also went ahead and implemented `literalDocBook`.

Is everyone OK with the names `literalExpression` and `literalDocBook`? Should that be `literalDocbook`?

----

Future work:
- pretty-print Nix values better, with one attribute per line for attrsets; use a `<programlisting>` if the rendered value is more than one line, a `<literal>` otherwise
- check default and example (non-literal) values against the type of the option (inside `mkOption`? when building the manual?). This is how I found most of the issues fixed in bb1d61120c837675b406934494e1c552d0d58125. See https://github.com/ncfavier/nixpkgs/commit/c0214f4eab9
