From: "Ekdohibs" <Ekdohibs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camlboot: init unstable-2021-09-08
Date: Mon, 20 Sep 2021 19:51:19 +0000
Message-ID: <138519.c923245417@nixpkgs.nixlore.dev>
In-Reply-To: <138519@nixpkgs.nixlore.dev>
References: <138519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138519#issuecomment-923245417
X-GitHub-Login: Ekdohibs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to answer the various questions:
- The "experiment" part is indeed quite old, I'd no longer consider this an experiment now that we build OCaml 4.07.
- The result should be bit-for-bit equivalent to the compiler produced using the bootstrap binary in the OCaml source (when removing all debug & source location information)
-  There are many dependencies between different files (although I tried to limit these to a maximum), so on an 8-core machine, parallel compilation is only 4x faster than single-core compilation, I expect there will be not much more improvement with more cores. Some files are bottlenecks taking ~30 minutes compilation time by themselves.
-  Support for a newer version of OCaml without replaying the whole bootstrap chain is planned, but harder, since we need to build Menhir to generate the OCaml parser (the generated parser with ocamlyacc is committed and treated as a source file, but is a generated file and thus should not be considered a source).
-  Replaying the bootstrap chain incrementally could be done, but it is not easy, as I think that unlike Rust, newer versions of OCaml aren't guaranteed to be built with the previous minor version.
