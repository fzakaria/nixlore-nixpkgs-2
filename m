From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Wed, 24 Feb 2021 08:22:12 +0000
Message-ID: <105910.c784897683@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-784897683
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For an easier review I have [another branch](https://github.com/miallo/nixpkgs/tree/nixos-rebuild/clean-commits), wich is identical in content, but has only three commits. Each commit is separated by different content: `nixos-version`, `list-generations` and `--generation`. This way you don't have to jump mentally between loosely related topics.

A couple of questions I am not sure about for `list-generations`:
- Is there any other useful information to show?
- Is the order fine?
- Truncate configuration revision (maybe if hash only)? Takes a lot of space if set to the flake-commit...
- Put the `(current)` tag in it's own column? This might reduce readability if there is no configuration revision for the current and the surrounding lines...
- Is there a more straight forward way to produce the `--json` output?
- In the man-page I only referenced the `--json` flag in the subsection of `list-generations`, since including it "top-level" looked as if it was for all options and it is already hard to understand all the available flags. Should this become it's own entry nevertheless? It currently isn't documented too well...
