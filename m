From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: skip tests on all archs
Date: Sat, 20 Nov 2021 12:53:40 +0000
Message-ID: <146706.c974646086@nixpkgs.nixlore.dev>
In-Reply-To: <146706@nixpkgs.nixlore.dev>
References: <146706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146706#issuecomment-974646086
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed. Don't know why I didn't think of this. Darwin's sandboxing inadequacy continues to cause pain.

I wonder whether a `DYLD_INSERT_LIBRARIES` interposing trick similar to `libredirect` (except intercepting network calls) might help this kind of situation. It would simply need to perform a pseudorandom remapping of port numbers based on a seed value specified in another environment variable.
