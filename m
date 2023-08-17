From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/trivial-builders: improvements
Date: Thu, 17 Aug 2023 13:42:22 +0000
Message-ID: <249721.rc1297242945@nixpkgs.nixlore.dev>
In-Reply-To: <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
References: <249721@nixpkgs.nixlore.dev> <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249721#discussion_r1297242945
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -67,99 +101,178 @@ writeTextFile {
> [...]
> +* `text` is the contents of the script.
> +* `runtimeInputs` is a list of derivations.
> +  For each runtime input `/nix/store/<store path>/bin` will be added to the `PATH` of the script before executing the contents of `text`.
> +* `checkPhase` is an optional script that can be run to verify the output file.
> +  It is empty by default and is typically used to perform syntax checks.
> +
> +In addition to setting the `PATH` based on `runtimeInputs`, `writeShellApplication` also sets some sane shellopts (`errexit`, `nounset`, `pipefail`)
> +and checks the resulting script with `shellcheck`.

Looks like the default `checkPhase` is shellcheck, so it's not run when changed.
