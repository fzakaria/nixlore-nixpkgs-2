From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.insightface: init at 0.7.3
Date: Fri, 28 Jul 2023 21:12:18 +0000
Message-ID: <244655.c1656340133@nixpkgs.nixlore.dev>
In-Reply-To: <244655@nixpkgs.nixlore.dev>
References: <244655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244655#issuecomment-1656340133
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mxnet fails to build on darwin.

> error: unknown warning option '-Werror=maybe-uninitialized'; did you mean '-Werror=uninitialized'? [-Werror,-Wunknown-warning-option]

Can you try the following? Copied from `pkgs/tools/networking/tgt/default.nix`.

```nix
env.NIX_CFLAGS_COMPILE = toString [
	# Needed with GCC 12
	"-Wno-error=maybe-uninitialized"
];
```
