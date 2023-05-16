From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jf: init at 0.2.2
Date: Tue, 16 May 2023 13:59:31 +0000
Message-ID: <231809.rc1195212177@nixpkgs.nixlore.dev>
In-Reply-To: <231809.rc1194961580@nixpkgs.nixlore.dev>
References: <231809@nixpkgs.nixlore.dev> <231809.rc1194961580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231809#discussion_r1195212177
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jf/default.nix b/pkgs/development/tools/jf/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "jf";
> +  version = "0.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "sayanarijit";
> +    repo = pname;

> There are many packages with `repo = pname`...

It implies they should be fixed too.
(Indeed this is on my backlog; I'll do this after or in parallel to removing `with lib;` occurrences...)

> Any particular reason not to use `pname`?

Ideally `pname` never changes, therefore there is no reason to parameterize it.
This would be equivalent to write `1+1` instead of `2`.

Further, it is not uncommon that `pname` can't be used directly as is.
E.G. when `src.repo` uses a mix of lowercase and uppercase letters (like openMSX).

So, what we should do? Write a complex expression that converts `pname` to `src.repo`?
Obviously no, because `pname` and `src.repo` will never change.
Just treat them as the constants they always were.

Further, it reduces interdependencies in the code.
