From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq_8_14: init at 8.14+rc1
Date: Tue, 28 Sep 2021 07:51:28 +0000
Message-ID: <138274.c928944608@nixpkgs.nixlore.dev>
In-Reply-To: <138274@nixpkgs.nixlore.dev>
References: <138274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138274#issuecomment-928944608
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's new from yesterday :wink: 

FTR, here is the current structure of `result`:

- `bin/`
- `lib/coq/theories`
- `lib/coq/user-contribs`
- `lib/coq-core/META` (and OCaml libs)
- `lib/coqide/META`
- `lib/coqide-server/META` (and OCaml libs)
- `lib/ocaml/4.10.2/site-lib/coq-core` (symbolic link to `lib/coq-core`)
- `lib/stublibs`
- `nix-support`
- `share/applications`
- `share/coq`
- `share/doc` (with just `LICENSE` and `README` files under `coq-core`, etc.)
- `share/man/man1`
- `share/pixmaps`
- `share/texmf/tex/latex/misc`

Do you see anything to fix? From my side, all I noticed is that there should probably also be a symlink from `lib/ocaml/4.10.2/site-lib/coqide-server` to `lib/coqide-server`.
