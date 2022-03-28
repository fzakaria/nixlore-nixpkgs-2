From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.QuickChick: Fix QuickChick command in Coq
Date: Mon, 28 Mar 2022 14:53:22 +0000
Message-ID: <164664.c1080756075@nixpkgs.nixlore.dev>
In-Reply-To: <164664@nixpkgs.nixlore.dev>
References: <164664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164664#issuecomment-1080756075
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Chobbes  To keep the discussion in one place I'll anwer https://github.com/Chobbes/nix-quickchick-test/pull/1#issuecomment-1080664199 here.

The commit that @vbgl found above that apparently broke this package moves executables (like OCaml, ocamlbuild etc) to `nativeBuildInputs`, these are inputs that are supposed to be run on the machine that builds the derivation and should be the same arch. In this case `QuickChick` uses OCaml at *runtime* which means it should also be in either `buildInputs` but more likely in `propagatedBuildInputs` since we need it on the machine that will run the program. Another solution might be to add `[ ocaml ]` in the consuming program/library but that is probably not better.

The reason I did the change to begin with is for cross-compilation to work better, it also allows us to add `strictDeps = true;` in the future which should make this distinction clearer by actually enforcing this.
