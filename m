From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange undefined symbol error under unknown circumstances
Date: Sun, 30 Aug 2020 05:00:29 +0000
Message-ID: <96654.c683376570@nixpkgs.nixlore.dev>
In-Reply-To: <96654@nixpkgs.nixlore.dev>
References: <96654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96654#issuecomment-683376570
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The culprit seems to be the strip hook that is included by default through stdenv: https://github.com/NixOS/nixpkgs/blob/18c8866f7740c717b66558649a44c9e40816c38a/pkgs/build-support/setup-hooks/strip.sh

Setting `dontStrip = 1` fixes this issue.

Not sure why stripping symbols would cause ld to go haywire.

Note that the issue crops up after patchelf runs on the stripped binary.
