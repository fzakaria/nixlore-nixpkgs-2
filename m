From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make it easier to integrate external derivations in nixpkgs
Date: Wed, 22 Feb 2023 12:20:04 +0000
Message-ID: <217679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217679
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With more projects adding support for nix (especially with flakes gaining adoption), I see a duplication of efforts between nixpkgs maintainers and open source authors providing a nix derivation for their projects.

If an open source author includes a nix derivation in their project, to include that project in nixpkgs, someone has to manually keep in sync the nix files between the original project and nixpkgs.

If a project already provides a nix derivation, which only depends on nixpkgs, can't we reuse it for nixpkgs? That way, we could avoid that extra sync work.

There are two extra benefits if we can reuse upstream nix code in nixpkgs:
- Binary cache: While we can use a 3rd party binary cache (like cachix), for open source projects, it is more convenient to use the nixos cache (cache.nixos.org). That way, users don't have to worry about any extra configuration, like `--accept-flake-config`.
- Hydra CI: Open source authors have the benefit of getting tests executed by hydra

A possible solution could be to leverage `passthru.updateScript`. I'm exploring that approach, but I'd like to hear any suggestions or ideas about how to keep in sync nix derivations between nixpkgs and external open source projects.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217679
