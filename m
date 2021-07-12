From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] doc: Add support for manpage references
Date: Mon, 12 Jul 2021 20:54:04 +0000
Message-ID: <130047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130047
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

NixOS manual, especially its Options appendix often reference UNIX man pages. Unfortunately, unlike DocBook, Markdown does not support such references. But even DocBook’s rendering is not very useful for people not familiar with the `foo(volnum)` notation (https://github.com/NixOS/nixos-search/issues/327).

First, let’s add support for [MyST’s roles](https://myst-parser.readthedocs.io/en/latest/syntax/syntax.html#roles-an-in-line-extension-point), which will allow us to reference it using `` {manpage}`foo(volnum)` `` syntax. Second, let’s add a filter that automatically linkifies stuff.

Additionally, since the syntax has been getting out of hand, let’s add a conversion script: `maintainers/scripts/db-to-md.sh <file.xml>`

###### What has been done

- [x] Checked that everything still works and renders fine
    - [x] Regenerated DocBook files for NixOS manual
    - [x] Built Nixpkgs manual
    - [x] Tested the conversion script
- [x] Ported the changes to NixOS search: https://github.com/NixOS/nixos-search/pull/329

###### Related issues

NixOS search issue that triggered this: https://github.com/NixOS/nixos-search/issues/303

Closes: https://github.com/NixOS/nixpkgs/pull/127394 – Pandoc filter that is now part of the conversion script.

cc @ryantm @blaggacao

Thanks @Kreyren for bringing this to my attention.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130047
base-commit: 057515d569de49287277a1c3920e9a4902becb14
