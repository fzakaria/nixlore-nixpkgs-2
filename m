From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove overuses of `with lib;`
Date: Fri, 21 Jun 2024 15:42:28 +0000
Message-ID: <208242.c2182995572@nixpkgs.nixlore.dev>
In-Reply-To: <208242@nixpkgs.nixlore.dev>
References: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-2182995572
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `with lib` in modules is a bit harder. Having it span over the entire file is not ideal but I understand why people are doing it because lib is used a lot in modules. Keeping it for options or functions locally which use a lot of lib is totally fine to me especially if it is more than 2 or 3 occurrences.
>
> Inheriting function from lib near the top of a file is more busy work for me and not improving much. Why do I need to keep track which functions from lib are used? Why do I need to scroll up and manually update the list? Why not just use `with lib` or write `lib.` before the function?

By necessity, `with` essentially turns symbol resolution within lazy. As a result, it masks errors that would normally occur when referencing a non-existent symbol in unevaluated branches of code. This undermines our trust in correctness of any non-trivial Nix expression such as a NixOS module, since those will likely contain extensive branching.

For instance, the following expression containing `with` will evaluate just fine in the default non-borked branch:
```nix
{ borked ? false }:
let
  a = 1;
in
with { };
if !borked then
  a
else
  aa + 1
```
But if we evaluate the borked branch, it reveals “undefined variable 'b'” error.

Getting rid of the `with` expression will make the error obvious in either branch, thus making it much more likely to be caught.

Or, if you want a real world example, see <https://github.com/NixOS/nixpkgs/pull/308033>.
