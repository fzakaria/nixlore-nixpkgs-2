From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: remove supported, replace with flakeExposed
Date: Fri, 22 Apr 2022 10:52:07 +0000
Message-ID: <168316.c1106377078@nixpkgs.nixlore.dev>
In-Reply-To: <168316@nixpkgs.nixlore.dev>
References: <168316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168316#issuecomment-1106377078
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yeah, let's track all of those in a `nativeStdenv` list and then use that for the flake.

Done in [761ba1a](https://github.com/NixOS/nixpkgs/pull/168316/commits/761ba1a61ecaf4739a326cb52b36336f4881cd03). I used `pureStdenv` to contrast against the “native stdenv” terminology used for e.g. `x86_64-freebsd` where an impure OS-provided libc would be used. The attribute now lists all platforms for which we have bootstrap-tools.

Edit: In theory we could compute this lists using `builtins.readDir`, but it's a little finicky for my taste and I do not know if flake eval would like it.
