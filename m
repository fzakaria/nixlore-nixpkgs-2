From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.progress:_0.1.1_=E2=86=92_0.2.1?=
Date: Fri, 14 Jan 2022 15:22:19 +0000
Message-ID: <155014.rc784929725@nixpkgs.nixlore.dev>
In-Reply-To: <155014.patch.55eac498436b@nixpkgs.nixlore.dev>
References: <155014@nixpkgs.nixlore.dev> <155014.patch.55eac498436b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155014#discussion_r784929725
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/terminal/default.nix b/pkgs/development/ocaml-modules/terminal/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    url = "https://github.com/CraigFe/progress/releases/download/${version}/terminal-${version}.tbz";
> +    sha256 = "sha256:0vjqkvmpyi8kvmb4vrx3f0994rph8i9pvlrz1dyi126vlb2zbrvs";
> +  };
> +
> +  propagatedBuildInputs = [ stdlib-shims uutf uucp ];
> +
> +  doCheck = lib.versionAtLeast ocaml.version "4.05";
> +  checkInputs = [ alcotest fmt ];

Also lists `astring` and `mtime` in opam file. Not sure if they are unneeded or propagated.
