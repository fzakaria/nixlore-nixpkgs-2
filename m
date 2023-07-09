From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Integration Test Driver: Improve documentation, Sync Docs with Code docstrings
Date: Sun, 09 Jul 2023 11:47:17 +0000
Message-ID: <242135.rc1257467462@nixpkgs.nixlore.dev>
In-Reply-To: <242135.r1520892895@nixpkgs.nixlore.dev>
References: <242135@nixpkgs.nixlore.dev> <242135.r1520892895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242135#discussion_r1257467462
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/machine-docstrings.nix b/nixos/lib/test-driver/machine-docstrings.nix
> @@ -0,0 +1,11 @@
> [...]
> +
> +let
> +  env = { nativeBuildInputs = [ python3 ]; };
> +in
> +
> +runCommand "machine-docstrings.md" env ''
> +  python3 ${./doc.py} ${./test_driver/machine.py} > $out
> +''

- Let's not make the derivations more fine grained than necessary. The per derivation overhead (e.g. HTTP requests for substitution) is more significant, and this will be part of almost every NixOS config.
- Rename `doc.py`.

```suggestion
runCommand "nixos-test-driver-docstrings" env ''
  mkdir $out
  python3 ${./extract-docstrings.py} ${./test_driver/machine.py} > $out/machine-methods.md
''
```
