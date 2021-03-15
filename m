From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dateparser: run tests
Date: Mon, 15 Mar 2021 17:12:26 +0000
Message-ID: <115843.c799591707@nixpkgs.nixlore.dev>
In-Reply-To: <115843@nixpkgs.nixlore.dev>
References: <115843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115843#issuecomment-799591707
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `TZPATH` is set in `lib/python3.9/_sysconfigdata__linux_x86_64-linux-gnu.py `.

One of the entries for `TZPATH` in that file, and the only one that exists on NixOS, is `/etc/zoneinfo`. That path is not accessible in the sandbox.
Maybe we could prepend `${tzdata}/share/zoneinfo` to `TZPATH` in our build of Python?
