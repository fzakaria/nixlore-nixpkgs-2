From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: merge equal packages using `outPath` attribute
Date: Wed, 31 Jan 2024 19:52:09 +0000
Message-ID: <223064.c1919826870@nixpkgs.nixlore.dev>
In-Reply-To: <223064@nixpkgs.nixlore.dev>
References: <223064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223064#issuecomment-1919826870
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we could have an alternative `package`

I think this is what we should go for.

Here's a concrete proposal that would also be reusable for https://github.com/NixOS/nixpkgs/pull/255086. I haven't fully thought it out, but it's a start, and @roberth probably has some opinions (also related is the recent https://github.com/NixOS/nixpkgs/pull/281536):

Introduce `types.derivationOutput`:
- It accepts any attribute with all of `.type == "derivation"`, some `.drvPath` and some `.outPath`
- It propagates these attributes in the final value:
  - `.type = "derivation"`
  - `.drvPath`
  - `.outPath`
  - `.outputs` (defaults to `[ "out" ]`)
  - All output attributes, so that outputs can be selected (defaults to just the `out` one)
  - `.outputSpecified`, so that `pkgs.hello` can be differentiated from `pkgs.hello.out` (defaults to `false`)
  - `.meta.outputsToInstall`, so that from `pkgs.hello` one knows which outputs to use (defaults to [not sure])
  - Maybe also `.outputName`
- Values can be merged if have the same `.drvPath`, `.outPath`, `.outputSpecified` and `.meta.outputsToInstall`. We could also check for `.outputs` and all the output attributes, but those can't be different unless you do funky stuff.

Notably `name` (and `pname`, `version`), `passthru`, `meta` (except `outputsToInstall`) won't be available on the result.

If necessary we could have a `types.derivationOutputWith { ... }` with custom options that allow both propagating _and_ equality checking certain extra attributes. E.g. if you need to select packages for a python environment, you might need `.pythonModule` (a `passthru`).
