From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml: 4.10.0 -> 4.10.2
Date: Sat, 27 Feb 2021 07:43:40 +0000
Message-ID: <114526.c787030959@nixpkgs.nixlore.dev>
In-Reply-To: <114526@nixpkgs.nixlore.dev>
References: <114526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114526#issuecomment-787030959
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a default version of OCaml in nixpkgs, represented by the `ocamlPackages` attribute set (without an explicit version number, as opposed to say `ocamlPackages_4_08`). This default version is used for building OCaml programs that are outside of this attribute set (e.g., Frama-C) and also for building OCaml libraries with other versions of the OCaml compiler. Therefore, your PR touches thousands of packages.

There is an other change in nixpkgs that must be done at some point is to update this default version to a more recent one (4.11, as the `ocamlPackages_4_12` set is not ready yet). When version 4.10 is no longer the default version, the minor update in this PR would impact much less packages.

Also, if 4.11 is made the default, what would happen to the initial motivation of this PR?
