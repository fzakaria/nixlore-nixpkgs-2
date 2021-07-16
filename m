From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.secp256k1-internal: init at 0.2.0
Date: Fri, 16 Jul 2021 06:39:54 +0000
Message-ID: <130278.c881215365@nixpkgs.nixlore.dev>
In-Reply-To: <130278@nixpkgs.nixlore.dev>
References: <130278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130278#issuecomment-881215365
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ocaml-ng` package set contains `ocamlPackages_N_NN` package sets corresponding to different versions of the OCaml compiler. Now that you’ve set `minimalOCamlVersion`, if you try to *evaluate* the attribute `ocaml-ng.ocamlPackages_4_05.secp256k1-internal`, you’ll get an error (this library is not available for that version of OCaml). Without the `minimalOCamlVersion` being set, evaluation will succeed but if you try to build the derivation, you’ll get a build-time error (because this library requires some functionalities of the language or of the standard library that are were not available with OCaml 4.05).

Build-time errors usually reveal bugs in `nixpkgs`: it is wrong to add a derivation that fails to build. Setting `minimalOCamlVersion` prevents this.
