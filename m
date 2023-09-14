From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] BEAM docs: recommend `nix-shell -p` and `shell.nix` instead of `nix-env`
Date: Thu, 14 Sep 2023 15:28:52 +0000
Message-ID: <255131.rc1326133340@nixpkgs.nixlore.dev>
In-Reply-To: <255131.patch.0e5bd2131469@nixpkgs.nixlore.dev>
References: <255131@nixpkgs.nixlore.dev> <255131.patch.0e5bd2131469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255131#discussion_r1326133340
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -44,10 +44,24 @@ There is also a `buildMix` helper, whose behavior is closer to that of `buildErl
> [...]
> +Example: Declarative shell
> +
> +```nix
> +let
> +  pkgs = import <nixpkgs> { config = {}; overlays = []; };
> +in
> +pkgs.mkShell {
> +  packages = with pkgs.beamPackages; [ rebar3 erlang-ls ];

Huge nit: If you don't add a further package, you avoid showing the user two things at the same time:

```suggestion
  packages = with pkgs.beamPackages; [ rebar3 ];
```
