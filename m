From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Wed, 15 Mar 2023 10:28:51 +0000
Message-ID: <220894.c1469747796@nixpkgs.nixlore.dev>
In-Reply-To: <220894@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#issuecomment-1469747796
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I recall, things usually happen like this:

1. new version of OCaml is released: it becomes the `ocamlPackages_latest` package set.
2. upstream libraries get updated to work with this new version of OCaml, and corresponding updates are made to `nixpkgs`
3. at some point, the `ocamlPackages_latest` set becomes usable (i.e, free of build failures) and the `ocamlPackages` set is updated

Currently, the `ocamlPackages_latest` set is not yet “usable” (those who want to use it definitely can, but they ask for it explicitly). It seems complete waste to ask Hydra to (attempt to) build it.

IMHO, if there are issues with the search facility, then these issues should be addressed at the level of search/indexing (i.e., not what is proposed in this PR).

Also, motivated contributors may try to improve the `ocamlPackages_5_0` set: `ounit2` needs a release, `lwt` needs some work, etc.
