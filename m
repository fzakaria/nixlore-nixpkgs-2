From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php80: fix on darwin
Date: Wed, 10 Mar 2021 10:57:46 +0000
Message-ID: <115487.c795246818@nixpkgs.nixlore.dev>
In-Reply-To: <115487@nixpkgs.nixlore.dev>
References: <115487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115487#issuecomment-795246818
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry, I missed the link. 🤓

Bummer that PHP doesn't show output for the failing tests, but this is an exact match for the set of tests that use `php_cli_server_start`. That essentially does `php -S localhost:8964`, and I guess either the bind or connect is failing because of sandboxing.

Flying blind here, but I updated the PR to set `__darwinAllowLocalNetworking` for opcache. Hopefully that fixes it?

We may also have to do this for the curl extension, because it has similar code in tests. Curiously, PHP itself should also test its builtin server this way, but it looks like we don't run `make test` for PHP itself at all, even on Linux: https://hydra.nixos.org/build/137932876/nixlog/1
