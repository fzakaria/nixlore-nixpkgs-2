From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "Enforce" better commit messages for Nixpkgs
Date: Fri, 18 Feb 2022 19:04:20 +0000
Message-ID: <160745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160745
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I increasingly notice PRs with important but non-trivial changes that lack an appropriate commit message and it's getting kinda annoying to tell every author. It also often happens that the author did write a description for the PR but the commit message has only a subject and no body (a bad pattern that emerged on GitHub).

IMO it'd be great if we could document the need for a good commit message more prominently.

E.g., the following is already good: https://github.com/NixOS/nixpkgs/blob/3ddc71525fd0d12083620b8d2b181f62e73ffff0/CONTRIBUTING.md#writing-good-commit-messages:
> In addition to writing properly formatted commit messages, it's important to include relevant information so other developers can later understand why a change was made. While this information usually can be found by digging code, mailing list/Discourse archives, pull request discussions or upstream changes, it may require a lot of work.

A link to https://cbea.ms/git-commit/ or another source would also be a good addition IMO (possibly even copying "The seven rules of a great Git commit message").
We might also want to explicitly mention that the commit messages for non-trivial changes should have a body that explains what, why, and how.

Depending on how often too brief / bad commit messages are a problem we might also want to add an item to the PR template:
https://github.com/NixOS/nixpkgs/blob/3ddc71525fd0d12083620b8d2b181f62e73ffff0/.github/PULL_REQUEST_TEMPLATE.md. Or e.g.:
```diff
-- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
+- [ ] Fits [CONTRIBUTING.md](../CONTRIBUTING.md) and has a [good commit message](../CONTRIBUTING.md#writing-good-commit-messages).
```

> For package version upgrades and such a one-line commit message is usually sufficient.

That is of course fine (assuming it's a trivial change that doesn't need any explanation).

It looks like the requirement for an appropriate commit message also isn't mentioned here:
https://nixos.org/manual/nixpkgs/stable/#chap-reviewing-contributions

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160745
