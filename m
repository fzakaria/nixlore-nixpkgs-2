From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq propagate ocamlBuildInputs
Date: Tue, 03 May 2022 09:41:55 +0000
Message-ID: <161977.rc863617707@nixpkgs.nixlore.dev>
In-Reply-To: <161977.patch.61cf90afc6f7@nixpkgs.nixlore.dev>
References: <161977@nixpkgs.nixlore.dev> <161977.patch.61cf90afc6f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161977#discussion_r863617707
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/coq.section.md b/doc/languages-frameworks/coq.section.md
> @@ -29,14 +29,19 @@ The recommended way of defining a derivation for a Coq library, is to use the `c
>  * `releaseRev` (optional, defaults to `(v: v)`), provides a default mapping from release names to revision hashes/branch names/tags,
>  * `displayVersion` (optional), provides a way to alter the computation of `name` from `pname`, by explaining how to display version numbers,
>  * `namePrefix` (optional, defaults to `[ "coq" ]`), provides a way to alter the computation of `name` from `pname`, by explaining which dependencies must occur in `name`,
> -* `extraNativeBuildInputs` (optional), by default `nativeBuildInputs` just contains `coq`, this allows to add more native build inputs, `nativeBuildInputs` are executables and `buildInputs` are libraries and dependencies,

I recommended @ulrikstrid in #161111 to add this advice distinguishing what should go in native build inputs and what should go in build inputs, but in the new version the distinction is removed: both entries say "list of programs and libraries" and it is not clear to the user whether they should extend one or the other.
