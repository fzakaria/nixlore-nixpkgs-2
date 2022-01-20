From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.s3transfer: enable tests
Date: Thu, 20 Jan 2022 07:10:23 +0000
Message-ID: <154280.c1017180226@nixpkgs.nixlore.dev>
In-Reply-To: <154280@nixpkgs.nixlore.dev>
References: <154280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154280#issuecomment-1017180226
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This passes for me on python 3.7, but fails on 3.8 and 3.9 (and probably any later version). The stack trace implicates multiprocessing. There was a change in python 3.8 that defaults multiprocessing to `spawn` instead of `fork` on macOS ([bpo-33725](https://bugs.python.org/issue33725), https://github.com/python/cpython/pull/13603). I suspect the underlying issue here is that upstream tests aren't compatible with `spawn` multiprocessing, and pass on linux where the default is still `fork`.
