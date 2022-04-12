From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add callLocklessFlake
Date: Tue, 12 Apr 2022 19:06:30 +0000
Message-ID: <167947.rc848780477@nixpkgs.nixlore.dev>
In-Reply-To: <167947.rc846648423@nixpkgs.nixlore.dev>
References: <167947@nixpkgs.nixlore.dev> <167947.rc846648423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167947#discussion_r848780477
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -13,6 +13,19 @@ rec {
> [...]
> +     referencing subflakes from a parent flake. The second argument allows
> +     specifying the inputs of this flake.
> +
> +     Example:
> +       callLocklessFlake ./directoryContainingFlake { inherit nixpkgs; }
> +  */
> +  callLocklessFlake = path: inputs: let
> +    r = {outPath = path;} //

After seeing that the current behavior does not match user expectations, I'm not convinced that we should leave this as is.

`outPath = builtins.path { name = "source"; inherit path; }` matches what flakes do iirc, and it could still be made optional afterwards.

> Let's not make the mistake again of doing too much.

In this case the mistake has already been made, and we better follow along.
I do not get the impression that non-store flake sources to be implemented. @tomberek, wdyt?
