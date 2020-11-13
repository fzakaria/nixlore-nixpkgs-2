From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.mirage: init at 3.9.0
Date: Fri, 13 Nov 2020 23:29:24 +0000
Message-ID: <103040.c727083630@nixpkgs.nixlore.dev>
In-Reply-To: <103040@nixpkgs.nixlore.dev>
References: <103040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103040#issuecomment-727083630
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm somewhat torn as well — `mirage` largely relies on stuff that is assumed to be installed *anyways*. Thus the UX for missing runtime dependencies is horrible (it shows it as command failure without any further information and you have to infer the cause from the exit code 127).

I think wrapping here could be harmful because it would limit the users choice of versions which make a difference:

* dune 1 vs. dune 2 (at least for the moment)
* different OCaml versions
* different ways of installing other dependencies (stateful opam, via a nix-shell, from nixpkgs, …) which also would in turn affect ocamlfind

I don't think that it's reasonable requiring users to use overriding to make these choices, so the simplest most user-friendly way seems to be relying on the environment.
