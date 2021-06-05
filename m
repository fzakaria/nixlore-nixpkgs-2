From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3Relx: link executables to bin dir and remove unnecessary dependency
Date: Sat, 05 Jun 2021 20:01:33 +0000
Message-ID: <124779.c855288665@nixpkgs.nixlore.dev>
In-Reply-To: <124779@nixpkgs.nixlore.dev>
References: <124779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124779#issuecomment-855288665
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for looking at this. I agree that it sounds like it's the setupHooks (and propagatedBuildInputs) that are causing the dependency on erlang in your case. I guess there are two ways of using beam dependencies in nixpkgs, the first way is that you use something like `buildRebar3`, and then your build inputs (also built with buildRebar3) become runtime dependencies (as does erlang), so you need the setup hooks. The other way is that you use them as build-time dependencies to build a release. I think this is actually a less idiomatic way of doing things from a `nixpkgs` perspective, because in this case rebar3 or mix doing the same work that `nix` is already capable of (resolving and bundling runtime dependencies). Because of that I think it's best to keep the setup hooks, and instead ensure that `{rebar3,mix}Release` don't propagate these dependencies. Actually I'm not sure how this happens, but with `rebar3Release` it already seems to work like this. This is what I tried:
```
$ git clone https://github.com/erlang-nix/rebar3_nix
$ cd rebar3_nix                                                                                                                                                                                                        
$ make -C tests    
$ NIX_PATH=nixpkgs=https://github.com/dlesl/nixpkgs/archive/rebar3-release-fixes.tar.gz nix-build tests/test_release
$ nix-store -q --tree ./result | grep erlang                                                                                                                                                                
```
I wonder why this isn't the case with mixRelease? Is there anything in `result/nix-support` (there isn't for `rebar3Release`).
Regarding removing the setupHook from the erlang derivation - it [looks like](https://erlang.org/doc/man/code.html) the root OTP dir is always on the code path, so this setupHook probably has no effect.
