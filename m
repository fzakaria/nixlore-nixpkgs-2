From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breakpointHook: Allow use of breakpointHook when cross-compiling
Date: Sat, 21 May 2022 13:54:39 +0000
Message-ID: <173604.c1133638496@nixpkgs.nixlore.dev>
In-Reply-To: <173604@nixpkgs.nixlore.dev>
References: <173604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173604#issuecomment-1133638496
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm:

before:

```
rick@nixos-asus:~/nixpkgs$ nix build .#pkgsCross.mingwW64.curl
warning: Git tree '/home/rick/nixpkgs' is dirty
error: assertion '(stdenv).isLinux' failed

       at /nix/store/l7h0v9i8phwcjixd3v2ilwf3n3rv5a29-source/pkgs/top-level/all-packages.nix:2793:20:

         2792|
         2793|   breakpointHook = assert stdenv.isLinux;
             |                    ^
         2794|     makeSetupHook { } ../build-support/setup-hooks/breakpoint-hook.sh;
(use '--show-trace' to show detailed location information)
```

after:

(it starts building things)

Thanks for fixing this!
