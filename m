From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Wed, 09 Jun 2021 01:24:08 +0000
Message-ID: <126289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The security.wrappers option is morally a set of submodules but it's
actually (un)typed as a generic attribute set. This is bad for several
reasons:

1. Some of the "submodule" option are not document;
2. the default values are not documented and are chosen based on
   somewhat bizarre rules (issue #23217);
3. It's not possible to override an existing wrapper due to the
   dumb types.attrs.merge strategy;
4. It's easy to make mistakes that will go unnoticed, which is
   really bad given the sensitivity of this module (issue #47839).

This makes the option a proper set of submodule and add strict types and
descriptions to every sub-option. Considering it's not yet clear if the
way the default values are picked is intended, ~this reproduces the current
behavior, but it's now documented explicitly~. I gave up and switched to sane
fixed defaults.

###### Things done

- [x] Tested via `sudo doas firejail` NixOS tests
- [x] Decided what to do about the default owner, group
- [x] Compared the permission before/after change
- [x] Document changes
- [x] Update any module relying on the bizzare default rules

@dotlambda @peterhoeg @ixmatus

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126289
base-commit: 0f279e2e0c1ba0ad5bfbd79f055b9a2a9773f080
