From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter macos: AttributeError: dlsym(RTLD_DEFAULT, GetMacOSStatusCommentString): symbol not found
Date: Wed, 08 Sep 2021 21:29:13 +0000
Message-ID: <136485.c915586139@nixpkgs.nixlore.dev>
In-Reply-To: <136485@nixpkgs.nixlore.dev>
References: <136485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136485#issuecomment-915586139
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an open PR which bumps the Python version here (https://github.com/NixOS/nixpkgs/pull/136254). When it gets merged this issue should get resolved.

@jaapterwoerds Using an overlay with 3.8.11 or older would probably also work fine - as long as it doesn't hit the nixpkgs cache. The problem only manifests when you don't build and run Python on the same macOS system. In particular, when you build on macOS < 11 and run it on macOS >= 11. The nixpkgs cache is populated with Python binaries that have been built on macOS < 11.
