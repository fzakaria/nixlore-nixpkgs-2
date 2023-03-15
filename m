From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Wed, 15 Mar 2023 13:42:25 +0000
Message-ID: <220894.c1470033817@nixpkgs.nixlore.dev>
In-Reply-To: <220894@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#issuecomment-1470033817
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vcunat It's just a single extra package set for OCaml 5.

Wrong premise, `ocamlPackages` is intentionally not built by Hydra: https://github.com/NixOS/nixpkgs/commit/ccd1029f58a3, so all binary cache for ocaml is “accidental”, i.e. due to other stuff depending on it. Requests to change this have so far not really garnered a lot of support the few times I have brought it up.

Changing this is something we could do, but I'd start with just the normal package set for starters – luckily building the ocamlPackages set is not very expensive.
