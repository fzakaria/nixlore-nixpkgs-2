From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [For Testing purposes only]
Date: Tue, 28 Sep 2021 22:52:54 +0000
Message-ID: <139514.c929681331@nixpkgs.nixlore.dev>
In-Reply-To: <139514@nixpkgs.nixlore.dev>
References: <139514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139514#issuecomment-929681331
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two specific instances that I linked are `rm -rf deps/!(sanitizers-cmake)/*` and `cp !(run).py $out/libexec # copy *.py excluding run.py (needs extglob)` so indeed glob patterns.

doing a little comby magic we have
`❯ comby 'extglob...!(:[regex])' '' -match-only -newline-separated -match-newline-at-toplevel`, it finds about 20 extglob with !(pattern) (all glob types) and only with with @(pattern) (a glob type)
