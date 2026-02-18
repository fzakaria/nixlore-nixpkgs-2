From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Wed, 18 Feb 2026 20:43:40 +0000
Message-ID: <222407.c3923115893@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#issuecomment-3923115893
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this one error when trying to build it

```
[onny@nixos:~/projects/nixpkgs]$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure -L .#pkgsCross.riscv64.pleroma
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'pleroma-riscv64-unknown-linux-gnu-2.10.0'
         whose name attribute is located at /nix/store/h71mdps3z0hg0qpy67jprsbvb0jgdq48-source/pkgs/stdenv/generic/make-derivation.nix:537:13

       … while evaluating attribute 'configurePhase' of derivation 'pleroma-riscv64-unknown-linux-gnu-2.10.0'
         at /nix/store/h71mdps3z0hg0qpy67jprsbvb0jgdq48-source/pkgs/development/beam-modules/mix-release.nix:172:5:
          171|
          172|     configurePhase =
             |     ^
          173|       attrs.configurePhase or ''

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: undefined variable 'pkgs'
       at /nix/store/h71mdps3z0hg0qpy67jprsbvb0jgdq48-source/pkgs/development/interpreters/elixir/generic-builder.nix:87:27:
           86|     # is executed at build time, not the spliced `inputs.erlang`.
           87|     nativeBuildInputs = [ pkgs.beam_minimal.interpreters.erlang makeWrapper ];
             |                           ^
           88|     buildInputs = [ erlang ];
```
