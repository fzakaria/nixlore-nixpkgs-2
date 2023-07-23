From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFC: Minimise accidental users of `minimal-bootstrap` package set
Date: Sun, 23 Jul 2023 03:57:05 +0000
Message-ID: <244966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244966
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Background

The `minimal-bootstrap` package set's goal to provide an opaque replacement for `bootstrap-tools` in the stdenv. The chain to get from the seed binary to that point includes many packages that may be outdated, insecure, or contain broken/missing features.  In addition the research into bootstrappable builds is always evolving, and we may want to add or remove packages into the internal dependency chain without guarantee of stability. These packages are not intended to be used directly by end-users.

## Issues

Tools (such as search.nixos.org, repology, etc.) currently index this package set and provide discoverability to users. Trying to use these packages in the real world will currently most likely fail, warning you that the only supported platform is `i686-linux`. However a more robust conditional check with better errors and documentation could be implemented to limit accidental use.

Another potential minor annoyance might be vulnerability scanning tools detecting the use of old package versions deep down in the stdenv bootstrap and triggering a false-positive. [Example (repology)](https://repology.org/projects/?search=&maintainer=&category=minimal-bootstrap&inrepo=nix_unstable&notinrepo=&repos=&families=&repos_newest=&families_newest=&vulnerable=on)

There are some tools that evaluate this package set that we do want to keep working. An important example would be Ofborg's eval checks and maintainer pings.

## Ideas

- Adding a `config` flag that guards usage of the package set with explanation and background information in an error message.
- Renaming `minimal-bootstrap` to something in a similar spirit to [ReactJS's `__SECRET_DOM_DO_NOT_USE_OR_YOU_WILL_BE_FIRED`](https://github.com/reactjs/react.dev/issues/3896)

I came up with two potential improvements but neither would completely solve all the issues. I'm very interested to get everyone's ideas and comments to work together for a solution.

## Maintainers

@amjoseph-nixpkgs @Artturin @Ericson2314 @06kellyjac @siraben

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244966
