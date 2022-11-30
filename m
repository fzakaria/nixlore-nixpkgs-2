From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.kaldi-active-grammar: fix build
Date: Wed, 30 Nov 2022 20:35:42 +0000
Message-ID: <203485.rc1036419251@nixpkgs.nixlore.dev>
In-Reply-To: <203485.rc1034006837@nixpkgs.nixlore.dev>
References: <203485@nixpkgs.nixlore.dev> <203485.rc1034006837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203485#discussion_r1036419251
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

I also tried it before saying that and it does not work. The fork is based on 1.7, we are on 1.8 - I am not interested in debugging this, and it's out of the scope of my changes: cleaning [openfst] up.
