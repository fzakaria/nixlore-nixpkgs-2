From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dose3: init 6.1
Date: Thu, 24 Jun 2021 17:26:24 +0000
Message-ID: <126721.rc658144938@nixpkgs.nixlore.dev>
In-Reply-To: <126721.rc658128928@nixpkgs.nixlore.dev>
References: <126721@nixpkgs.nixlore.dev> <126721.rc658128928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126721#discussion_r658144938
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dose3/default.nix b/pkgs/development/ocaml-modules/dose3/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    python39Packages.pyyaml   # Replaces: conf-python3-yaml
> +    dpkg                      # Replaces: conf-dpkg
> +  ];
> +  checkInputs = [
> +    odoc
> +    ounit
> +  ];
> +  doChecks = true;

Thanks. Now it breaks on [tests](https://gitlab.com/irill/dose3/-/blob/master/src/applications/dune):
`dose-tests alias src/applications/runtest (exit 127)`, will investigate it.
