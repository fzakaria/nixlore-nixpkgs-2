From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pianobooster: Fix 'Could not find the Qt platform plugin "xcb" in ""' for
Date: Thu, 03 Dec 2020 13:09:26 +0000
Message-ID: <105663.r543926788@nixpkgs.nixlore.dev>
In-Reply-To: <105663@nixpkgs.nixlore.dev>
References: <105663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105663#pullrequestreview-543926788
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi @mannahusum! Thanks for your first contribution! This is mostly correct, but there's a few minor problems with it that we need to address:
* This targets the ``release-20.09`` branch directly. Standard practice is to commit to ``master`` branch first and then backport it to ``release-20.09`` (see the Contributing document, basically ``git checkout -b fix-pianobooster release-20.09`` in a new pull request.
* Assuming that this was on the correct branch, the below change would need to be made to the diff to match standard conventions
* You might be able to keep this PR and make it meet our conventions by running ``git rebase --interactive master`` and deleting everything except the pianobooster commit. Then push & change the target branch at the top of this PR screen. If you don't want to/can't figure out how to do that, close this PR, open a new one with the correct git branching etc, then tag me in it & I'll follow up.

Standard checklist:
* [x] Diff mostly LGTM
* [ ] Commits: targets ``release-20.09`` branch when it shouldn't, extra pull commit
* [x] Builds via ``nix-review``, don't see missing xcb (can't fully start b/c I'm running on a headless machine).

```
https://github.com/NixOS/nixpkgs/pull/105663
1 package built:
pianobooster

$ nix-shell ~/.cache/nixpkgs-review/pr-105663/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-105663]$ pianobooster
qt.qpa.xcb: could not connect to display 172.27.64.1:0.0
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```
