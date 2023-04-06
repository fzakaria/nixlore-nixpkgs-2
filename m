From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: add support for -native-compiler yes
Date: Thu, 06 Apr 2023 10:00:13 +0000
Message-ID: <224110.c1498800132@nixpkgs.nixlore.dev>
In-Reply-To: <224110@nixpkgs.nixlore.dev>
References: <224110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224110#issuecomment-1498800132
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zimmi48 I did not test any native builds other than the stdlib yet. It's entirely possible I will have to make OCaml a propagated build.

>I have also some concerns regarding the naming choice for the derivation argument / attributes. People that are not well-informed might think that "native" is something much more basic (e.g., building Coq with ocamlopt rather than ocamlc) and might miss that it is "just" about enabling / building Coq libraries with the native compiler.

Absolutely. I think renaming to `nativeCompiler` would perhaps be more sensible. I'm also not super convinced that having a coqNative mirror package is a good idea. Perhaps just allowing it to be configured would be enough. That way we wouldn't have to maintain packages and their native versions. It's not like OCaml flambda also has it's own package set, but you can generate it if you wish.

I'll look into making a coq-nix-toolbox PR.
- https://github.com/coq-community/coq-nix-toolbox/pull/140
