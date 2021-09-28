From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py3c: unconditionally drop -Werror (fix gcc-11 build)
Date: Tue, 28 Sep 2021 20:57:46 +0000
Message-ID: <139748.c929619573@nixpkgs.nixlore.dev>
In-Reply-To: <139748@nixpkgs.nixlore.dev>
References: <139748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139748#issuecomment-929619573
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package's metadata claims it's a layer to mitigate python2/3 API mistatch:
```
nix-repl> py3c.meta.description
"Python 2/3 compatibility layer for C extensions"
```

It makes sense for a package test test to test both backend implementations.

On my system `py3c` is pulled in by subversion (don't know why, `py3c ? null` should default to null AFAIU). Looks like it's the only user in the whole `nixpkgs`.
