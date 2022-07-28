From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] treewide: automatically md-convert option descriptions
Date: Thu, 28 Jul 2022 21:31:14 +0000
Message-ID: <183491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183491
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

alternative to #183105, this time the conversion was done automatically with a rather small program.

the conversion procedure is simple:

 - find all things that look like options, ie calls to either `mkOption` or `lib.mkOption` that take an attrset. remember the attrset as the option
 -  for all options, find a `description` attribute who's value is not a call to `mdDoc` or `lib.mdDoc`
 -  textually convert the entire value of the attribute to MD with a few simple regexes (the set from mdize-module.sh)
 - if the change produced a change in the manual output, discard
 - if the change kept the manual unchanged, add some text to the description to make sure we've actually found an option. if the manual changes this time, keep the converted description

this procedure converts 80% of nixos options to markdown. around 2000 options remain to be inspected, but most of those fail the "does not change the manual output check": currently the MD conversion process does not faithfully convert docbook tags like \<code\> and \<package\>, so any option using such tags will not be converted at all.

conversion were done using https://github.com/pennae/nix-doc-munge, which has much the same interface as `mdize-module.sh`: pass it a bunch of module paths as arguments, and it'll convert stuff. it probably makes most sense to review the tool instead of the patch, because the patch is gigantic (10k lines in 1052 files changed!)

### files dropped due to conflicts

- nixos/modules/services/continuous-integration/gitlab-runner.nix
- nixos/modules/services/x11/window-managers/fvwm.nix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/183491
base-commit: 0502d9466ae58ac203341c56c8901d7826fb4498
