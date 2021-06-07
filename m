From: "ianthehenry" <ianthehenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3: set an explicit high priority
Date: Mon, 07 Jun 2021 02:36:05 +0000
Message-ID: <126038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126038
X-GitHub-Login: ianthehenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there are multiple derivations named `python3`, none of which have an explicit `meta.priority`. This means that `nix-env -i python3` will give a different result than `nix-env -iA nixpkgs.python3`, and `nix-env -u` is not useful when you have `nixpkgs.python3` installed.

So we explicitly raise the priority of `nixpkgs.python3`, so that `nix-env -i python3` will no longer try to install an alpha version of python3 just because it has a higher version number.

###### Motivation for this change

Fixes https://github.com/NixOS/nixpkgs/issues/126036

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I verified this change by using `nix-env -qa`:
```
$ nix-env -qa python3 --json -f . | jq '.[] |= .meta.priority'   {
  "python310": null,
  "python36": null,
  "python36Full": null,
  "python37Full": null,
  "python37": null,
  "gnuradio3_8Packages.python": -10,
  "python38": null,
  "python38Full": null,
  "python3Full": -10,
  "sourcehut.python": -10,
  "python39": null,
  "python39Full": null
}
```
Which does not include `python3` because it's identical to `sourcehut.python3`, but can be confirmed separately:
```
$ nix-env -qaA python3 --json -f . | jq '.[] |= .meta.priority'
{
  "python3": -10
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126038
base-commit: dd03217d4944e2ce7f1991dbeacb482e8d5cc2ff
