From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] stdenv/check-meta: deep type checks
Date: Tue, 06 Dec 2022 18:46:09 +0000
Message-ID: <204840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204840
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check `meta` attributes deeply: `meta.maintainers = [ 42 ];` now results in an evaluation error if `checkMeta` is enabled. Adds a `lib.typeCheck` function that performs deep type checks.

Prior context (optional): https://github.com/NixOS/nixpkgs/pull/6794#issuecomment-1003397767, https://github.com/NixOS/nixpkgs/pull/191171, https://github.com/NixOS/nixos-search/issues/391

**Note: this does NOT set `checkMeta` to `true` by default, it only changes what happens when it is.**

I used the following command (extracted from OfBorg) to run the checks:
```sh
nix-env --json -f '<nixpkgs>' -I nixpkgs=. --arg config '{
  checkMeta = true;
  handleEvalIssue = reason: msg:
    if builtins.elem reason ["unknown-meta" "broken-outputs"] then abort msg else true;
}' -qa --out-path --meta > /dev/null
```
EDIT: this is not enough as it does not recurse into attrsets, I'd have to use OfBorg's [outpaths.nix](https://github.com/NixOS/ofborg/blob/released/ofborg/src/outpaths.nix) but my computer doesn't have enough memory...

It would be nice to abstract this into a script somewhere in nixpkgs, so that people can run it locally without needing OfBorg (and OfBorg can then just call it). Where should it go? `maintainers/scripts`? `nixpkgs-basic-release-checks.nix`?

I've left a few TODOs in the code, they don't have to be addressed in this PR (but they could).

Ping everyone remotely involved, feel free to ignore if you're not interested: @piegamesde @Profpatsch @sternenseemann @roberth @tazjin @SuperSandro2000 @7c6f434c @mweinelt @amjoseph-nixpkgs @K900

---
GitHub: https://github.com/NixOS/nixpkgs/pull/204840
base-commit: 94747ae8369bbc86984166d6ef7542b6371a015e
