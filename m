From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 2022.10.14.1 -> 2022.11.14
Date: Mon, 28 Nov 2022 12:37:30 +0000
Message-ID: <202265.rc1033490903@nixpkgs.nixlore.dev>
In-Reply-To: <202265.rc1033475122@nixpkgs.nixlore.dev>
References: <202265@nixpkgs.nixlore.dev> <202265.rc1033475122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202265#discussion_r1033490903
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/fhsenv.nix b/pkgs/applications/misc/bottles/fhsenv.nix
> @@ -0,0 +1,101 @@
> [...]
> +, extraPkgs ? pkgs: [ ]
> +, extraLibraries ? pkgs: [ ]
> +}:
> +
> +let fhsEnv = {
> +  targetPkgs = pkgs: with pkgs; [
> +    bottles-unwrapped
> +    vkbasalt

It is necessary to have `vkbasalt` in `targetPkgs` because Bottles doesn't let you enable the checkbox if it can't find vkBasalt in (you guessed it) a hardcoded path.

This is basically like patching Bottles to force "checkbox enableable" to True (to be fair, I could do that instead (it achieves the same result), but it would be harder to maintain). As I said, the checkbox won't do anything if `vkbasalt` isn't in `environment.systemPackages` (or `nix-env -i`).

If I don't put `vkbasalt` in `targetPkgs` (or patch Bottles), then it would be "the checkbox is forced off even if `vkbasalt` is in `environment.systemPackages`".
