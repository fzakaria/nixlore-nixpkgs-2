From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discourse package update script can't find gem
Date: Wed, 26 Apr 2023 23:29:08 +0000
Message-ID: <228426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228426
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am attempting to follow the directions in <nixpkgs/pkgs/servers/web-apps/discourse/how_to_update.md> to prepare an update of Discourse from 3.1.0b2 to 3.1.0b4, which is the live in-production version upstream. They do not work; specifically I get a build failure pertaining to the Ruby gem `sass-embedded`, as detailed below.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use `update.py print-diffs` and manually tweak the backend settings in the module definition to track upstream changes.
2. `Use update.py update`
3. Run `discourse.tests` as directed by the documentation.

Observe that the package does not build.

The gem to blame can be determined either by bisecting the diff on gemset.nix, or by tracing through the evaluation of the nix build functions for Ruby. I did the latter.

### Expected behavior
The build should complete; there is no way to know whether the tests should additionally pass, but it would be nice.

### Screenshots
```
$ nix build -L -f ../../../../ discourse.tests
error: attribute 'source' missing

       at /home/irenes/ops/nixpkgs/pkgs/development/ruby-modules/bundled-common/functions.nix:88:14:

           87|     inherit ruby;
           88|     inherit (attrs.source) type;
             |              ^
           89|     source = removeAttrs attrs.source ["type"];
(use '--show-trace' to show detailed location information)
```
### Additional context
These upgrade directions are new, as is the script they rely on, update.py, which itself relies on the Ruby Bundler package and the nix-specific tool bundix. Based on the commit history, I appear to be the first person other than the maintainer to attempt to do this.

What I have found is that update.py produces a gemset.nix which is missing the sources attribute for one specific dependency. This causes the build to fail. That dependency is sass-embedded, and from my debugging it appears that the reason is that no x64_64-linux version of it was ever uploaded to rubygems.org.

This looks like it might be a bundix bug rather than an update.py bug, but unfortunately I am not sufficiently fluent in Ruby to know whether this is expected behavior. What I do know is that it leads to a build failure; if the determination is that this should be filed against bundix, I am happy to take that one. I am somewhat confused why there are platform-specific versions of these uploads at all, as I had understood Ruby to be an interpreted language.

### Notify maintainers
@talyz any help would be lovely and much appreciated <3

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 22.11 (Raccoon), 22.11.20230222.c95bf18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
(but nix-info lies; I'm using flakes, so the channel is irrelevant. I'm on 22.11 though)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228426
