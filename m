From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add callLocklessFlake
Date: Fri, 15 Apr 2022 08:20:09 +0000
Message-ID: <167947.rc851139833@nixpkgs.nixlore.dev>
In-Reply-To: <167947.rc846648423@nixpkgs.nixlore.dev>
References: <167947@nixpkgs.nixlore.dev> <167947.rc846648423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167947#discussion_r851139833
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

After some thought, this scenario seems rather serious:

1. user sees that `outPath` isn't copied, uses it for some sources imports, etc
2. user applies `callLocklessFlake` to directory with confidential files, which is safe to do
3. we change `callLocklessFlake` to match other users' expectations of calling `builtins.path`
4. user updates Nixpkgs
5. user unknowingly puts confidential files in the store or binary cache

A similar scenario exists for the opposite direction, where a store path size (and therefore closure size) can increase unknowingly.

It seems like it's a matter of time before someone comes along to make it do the "right" thing and enact (3), so let's preempt that by adding a `copy` parameter without a default, fixing the problem at (1). We can assign a default once flakes stabilize and when we know how this function is used in practice.

> I'm not sure what the behavior is with builtins.path in term of multiple copies.

Subflakes always call it, so `outPath` is always a top-level path. It may not always do this in the future, but for now it seems that we should replicate that behavior. (Maybe I've been holding it wrong, or maybe this changes)
There's no need for the flake to be a subflake and normal flakes also put `outPath` in the store on way or another.
