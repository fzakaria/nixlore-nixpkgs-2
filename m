From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.{lwt,ocplib-endian}: fix for OCaml >= 5
Date: Wed, 19 Apr 2023 12:41:01 +0000
Message-ID: <227050.c1514666268@nixpkgs.nixlore.dev>
In-Reply-To: <227050@nixpkgs.nixlore.dev>
References: <227050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227050#issuecomment-1514666268
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do you restrict the patches to OCaml ≥ 5.0?

Because `bigarray` is no more standalone since OCaml 5.0.

> This PR changes the derivation hashes even when the patch is not applied and causes rebuild…

That could be fixed by `postPatch = if cond then ... else null`, but do we really want to do that?

> Also, the commit message (and the title of this PR) is rather misleading.

Both `ocaml-ng.ocamlPackages_5_0.lwt` and `ocaml-ng.ocamlPackages_5_0.ocplib-endian` are perfectly buildable without this PR. What would you suggest as an alternative of the commit message?
