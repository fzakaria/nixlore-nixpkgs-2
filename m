From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `substituteAll` is a terrible function and we need to stop using it / fix it
Date: Sun, 11 Jun 2023 17:25:47 +0000
Message-ID: <237216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237216
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Status

- [x] ~~`pkgs.substituteAll`~~
- [ ] bash     `substituteAll`

## Issue description

`substituteAll` is a bash function and a Nix function in `pkgs`.

The bash function is bad because
 - it takes variables from the environment, which is too easily affected, and often the definition of those values is through `mkDerivation` arguments, in which case it is not clear that any relation exists between the definition and the usage.
   - example: https://github.com/NixOS/nixpkgs/pull/237040#discussion_r1225384166
 -  the variables tend to be hard to grep. For one, the @ signs are omitted anywhere but in the file
    - this is a `--subst-var` complaint as well

The Nix function is even worse. Nix has semi-structured data, so the expectations are a bit higher. Variables passed to the `pkgs.substituteAll` functions all get substituted into the file, right? ... WRONG! Those variables are poured carelessly into `mkDerivation`, which assigns special meaning to them, and even ignores and replaces some, like `system`.

### Steps to reproduce

- https://github.com/NixOS/nixpkgs/pull/228133#issuecomment-1586226551

## Technical details

`substituteAll` would be useful if it wasn't such a hack. Maybe something could be achieved with structuredAttrs, so that the variables aren't taken from the environment, but from a separate, safe, json file.

There's also this. Not sure if I want to know more about the horrors inside.
 - https://github.com/NixOS/nixpkgs/issues/28086

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237216
