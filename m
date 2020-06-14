From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fast-downward: 2019-05-13 -> 19.12, build on darwin, fix runtime issues
Date: Sun, 14 Jun 2020 21:16:00 +0000
Message-ID: <90281.c643823235@nixpkgs.nixlore.dev>
In-Reply-To: <90281@nixpkgs.nixlore.dev>
References: <90281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90281#issuecomment-643823235
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing package is broken even on Linux, in fact:
```
nix run -f '<nixpkgs>'  fast-downward -c fast-downward domain.pddl problem-1.pddl --search "astar(add())"                                                                         /tmp
INFO     Running translator.
Could not find build 'release' at /nix/store/d0xizg2aqqar6g1ls9mjmzj38z67r422-fast-downward-2019-05-13/lib/python3.7/site-packages/builds/release/bin. Please run './build.py release'.
```
I'm having a quick look at fixing this.
