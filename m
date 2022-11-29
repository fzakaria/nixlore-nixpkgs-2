From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.kaldi-active-grammar: fix build
Date: Tue, 29 Nov 2022 18:12:11 +0000
Message-ID: <203485.rc1035102852@nixpkgs.nixlore.dev>
In-Reply-To: <203485.rc1034006837@nixpkgs.nixlore.dev>
References: <203485@nixpkgs.nixlore.dev> <203485.rc1034006837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203485#discussion_r1035102852
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaldi-active-grammar/fork.nix b/pkgs/development/python-modules/kaldi-active-grammar/fork.nix
> @@ -13,15 +13,33 @@
> [...]
>      };
>      buildInputs = [ zlib ];
> -  }); in
> +  });
> +
> +  # commit f07a0615ea82351bbddc0799364774cb350ff759 "openblas: 0.3.20 -> 0.3.21"
> +  # ... breaks header compatibility with the outdated kaldi-active-grammar tree.
> +  old-openblas = openblas.overrideAttrs (prev: rec {

Pushed @risicle's suggestion; @SuperSandro2000: KAG uses a openfst fork, so it's not the same.

(I tried typing this with the working build and *it* does work, but effort. Spent like two minutes figuring out I need to say "location <500ms> say <200ms> super <500ms> tab" or a longer string)
