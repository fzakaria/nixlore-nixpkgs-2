From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fixes for OCaml 5.0
Date: Sat, 10 Jun 2023 01:57:43 +0000
Message-ID: <235547.c1585421873@nixpkgs.nixlore.dev>
In-Reply-To: <235547@nixpkgs.nixlore.dev>
References: <235547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235547#issuecomment-1585421873
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vlq` could have been fixed with:

```
    propagatedBuildInputs = [ camlp-streams ];
    postPatch = ''
      substituteInPlace "src/dune" --replace \
        '(public_name vlq))' '(libraries camlp-streams)(public_name vlq))'
    '';

```
