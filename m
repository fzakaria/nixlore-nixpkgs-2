From: "Chobbes" <Chobbes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.QuickChick: Fix QuickChick command in Coq
Date: Mon, 28 Mar 2022 16:59:47 +0000
Message-ID: <164664.c1080914269@nixpkgs.nixlore.dev>
In-Reply-To: <164664@nixpkgs.nixlore.dev>
References: <164664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164664#issuecomment-1080914269
X-GitHub-Login: Chobbes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gotcha, thanks for the explanations, that makes sense.

One concern that I have is that some projects may need `ocamlbuild` as well as `QuickChick` (this is the case for Vellvm currently, though it currently uses a special version of QC). So ideally, whatever fix gets implemented should allow a project depending on `QuickChick` to also use `ocamlbuild` to build extracted Coq code. I guess this means the `ocamlbuild` that QC uses and the project uses should be the same and be able to find extra ocaml libraries that the project relies upon too? In normal `opam` land QC and the project would use the same `ocamlbuild`, anyway.

It looks like `nixpkgs/master` has some changes in `QuickChick` relative to `21.11` that remove `ocamlbuild` from the propagated build inputs, so that might also be relevant to what we're trying to fix?

Also, I believe newer versions of QuickChick remove the `perl` dependency: https://github.com/QuickChick/QuickChick/commit/7433779e7c79c94aa46c9b8f0dbdd4348abc69ad
