From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter: 1.22.4 -> 1.22.5/1.22.6
Date: Tue, 02 Feb 2021 00:33:00 +0000
Message-ID: <111620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111620
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: `flutter`

current version: `1.22.4`
desired version: `1.22.5` or `1.22.6`

###### Notify maintainers

maintainers: @thiagokokada @ericdallo @babariviere

###### Note for maintainers

I had to [revert](https://github.com/NixOS/nixpkgs/pull/111187) the bump for `1.22.5` version of Flutter because while it builds it doesn't work. While investigating the issue today I discovered that the issue is that `flutter` (not `flutter_tools`, that is the CLI for `flutter`) seems to either not shipping with `sky_engine` anymore or something else.

I tried to build `flutter` but it can't resolve `sky_engine` dependency, probably because this is some internal `flutter` dependency (it seems Sky Engine was the name of Flutter before). So the build system for Flutter is broken for any newer version of Flutter (assuming this is the way Google will ship Flutter from here on).

I did some initial investigation on how to fix it. Assuming we will need to build Flutter from scratch we can follow this: https://github.com/flutter/flutter/wiki/Setting-up-the-Engine-development-environment. However this seems fairly complicated, and Google changes its build system constantly (just see Chromium for example). So I don't think we will want to follow this path.

We have some other options: we could simply download the Flutter, mount a `buildFHSUserEnv` and assume that Flutter is impossible to package. Or some other idea, I am opening this issue so we maintainers can discuss it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111620
