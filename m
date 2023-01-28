From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove overuses of `with lib;`
Date: Sat, 28 Jan 2023 16:17:56 +0000
Message-ID: <208242.c1407431344@nixpkgs.nixlore.dev>
In-Reply-To: <208242@nixpkgs.nixlore.dev>
References: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-1407431344
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is not when with is used in meta where it is very local and only covering a few lines. I am completely against changing those treewide.

I am not happy with such uses because it is easy to extrapolate them. `with` should be regarded as an exception and not a rule.

> For example the following code snippet is backwards and is making the code longer and harder to understand especially for beginners which only start to learn the language.

Day after day you youself justify many seemingly equivalent pieces of code as "do this the other way because it will not break splicing", or any other obscure reference to Nixpkgs internals.

Do you think a beginner that is trying to package a Python library will understand why there are seemingly equivalent appearances of `python3.pkgs` and `python3Packages` around the codebase and be OK with a mere "splicing"?

I could buy the "shorter and easier to understand" idea right before the "beginner" part. Hell, day after day I pick beginners failing to understanding the CONTRIBUTING guide! Definitely we have way more problems with beginners than longer codes.

Just to be sure: I am not being elitistic about the beginners above (sometimes I am, but not here and now). It is completely the reverse - our documentation is still a bit far from beginner-friendliness.

> If I show them both I would expect them to ask why not the first one is used and my answer would be "I don't get it either why this was changed, makes no sense to me 🤷🏼"

I always link the [nix.dev anti patterns](https://nix.dev/recipes/best-practices) guide - a [NixOS-backed reference](https://github.com/NixOS/nix.dev).

-----------------------------

About the example below

> ```
> # instead of:
> buildInputs = with pkgs; [ curl jq ];
> 
> # try this instead:
> buildInputs = builtins.attrValues {
>   inherit (pkgs) curl jq;
> };
> ```

The aforementioned "beginners" you cited write, without hesitation, code like

```
{pkgs}:
 with pkgs;

stdenv.mkDerivation rec {
. . . 

buildInputs = [ jq curl ];
.  .  .
}
```

This is a typical example of a beginner code trying to be merged into Nixpkgs.

Certainly, the Nixpkgs way below:

```
{ lib
, stdenv
, curl
, jq
}:

stdenv.mkDerivation rec {
. . . 

buildInputs = [ jq curl ];
.  .  .
}
```

is what I would call  _longer and harder to understand especially for beginners which only start to learn the language_.

> Inheriting function from lib near the top of a file is more busy work for me and not improving much. Why do I need to keep track which functions from lib are used? Why do I need to scroll up and manually update the list? Why not just use with lib or write lib. before the function?

I explained this a hundred times in a row: that was a _draft_ - a **draft**, subject to incremental, future polishing.
