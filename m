From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter: 1.22.0 -> 1.22.4, drop non-stable versions
Date: Wed, 06 Jan 2021 19:28:29 +0000
Message-ID: <108606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108606
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name:

current version: 1.22.0
desired version: 1.22.4

###### Notify maintainers

maintainers: @babariviere @ericdallo

###### Note for maintainers

I am trying to make this bump happen, but one of the difficult that I am having is that we need to bump 3 different channels: `stable`, `beta`, `unstable`. However, I don't think having 3 different Flutter channels makes too much sense:

- I don't think we have multiple different packages supporting beta or development versions of other compilers/frameworks (we support multiple versions of GCC for example, but it is multiple stable versions instead of unstable/development versions)
- We already have a `mkFlutter` function exposed in `all-packages` that allows users that need to run a different version of Flutter that is packaged currently

Having 3 different versions make this bump really difficult, specially since we also need to patch Flutter.

So I have a proposal of dropping the beta and dev versions and only keep stable branch, WDYT @ericdallo @babariviere ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108606
