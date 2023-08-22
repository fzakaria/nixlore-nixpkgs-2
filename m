From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 22 Aug 2023 11:14:17 +0000
Message-ID: <209870.c1687986302@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1687986302
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`radicle-upstream` regressed as https://hydra.nixos.org/build/230798461 : 

```
setting interpreter of /nix/store/356czrh003r1h1dija9cpxq3yvs3l47i-git-remote-rad-0.3.0/bin/git-remote-rad
searching for dependencies of /nix/store/356czrh003r1h1dija9cpxq3yvs3l47i-git-remote-rad-0.3.0/bin/git-remote-rad
    libgcc_s.so.1 -> not found!
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/356czrh003r1h1dija9cpxq3yvs3l47i-git-remote-rad-0.3.0/bin/git-remote-rad
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
/nix/store/rk3g4mxrs84bv1vanqnzpdkhm73ksr0z-stdenv-linux/setup: line 87: pop_var_context: head of shell_variables not a function context
/nix/store/rk3g4mxrs84bv1vanqnzpdkhm73ksr0z-stdenv-linux/setup: line 1459: pop_var_context: head of shell_variables not a function context
/nix/store/rk3g4mxrs84bv1vanqnzpdkhm73ksr0z-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
```

The bisect is not very precise as most commits don't evaluate, but all seem to point to this branch:

$ git bisect skip
There are only 'skip'ped commits left to test.
The first bad commit could be any of:
86ca0faff759bb28901079e643c55c3f6a4ea47d
d7fe0a5548413fedb2c23d8b7d9864c99350e226
c6bd37a69160e7e436d9b8fba1ff12d0678ccf1a
fed2300bea5e0451c6fe55535f0a8f471a5d8c35
7553d0fe29801938bcb280bb324b579ef9016aea
96588eb3de55931e8b92a4f78f44342598f7ed5c
5f57c2e0f97a83bf5691ac3a29da6ef9b44535c4

Filed https://github.com/NixOS/nixpkgs/issues/250744 for `radicle-upstream` failure
