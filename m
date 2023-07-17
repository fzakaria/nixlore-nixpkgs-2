From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixpkgs manual: Don't render Contributing section
Date: Mon, 17 Jul 2023 21:35:06 +0000
Message-ID: <244056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244056
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The [Contributing](https://nixos.org/manual/nixpkgs/stable/#part-contributing) section should not be rendered in the Nixpkgs manual, because it's not something users of Nixpkgs need to know. Only Nixpkgs developers need to know that, and developers can read Markdown files in the source code directly or see them rendered on GitHub.

Compared to user-facing documentation, contributing documentation is closely tied to the source code. This gets especially annoying once we try to expand the contributing documentation to explain how to contribute to more specific parts of Nixpkgs, because we don't want to create a separate section for each part of the source code.

This is motivated by the [new draft file structure documentation](https://github.com/NixOS/nixpkgs/pull/237439/files#diff-d9e77bfcb681fae6baf681117c55d2b9119546a2a8727a876a8b497fa69dcd90) which talks about various directories and files in Nixpkgs. We should create README's in these directories that explain them in more detail (which I did for `lib` in https://github.com/NixOS/nixpkgs/pull/244044), but it's awkward then because why is only the general overview rendered and not the individual parts.

Also, the rendered manual progresses with releases and channel updates, which makes sense for users, but contributors shouldn't orient themselves on those, because they might be outdated. Instead contributors should always look at the latest state of the main branch.

## Proposal

- Move the contents of the Contributing section into fitting Markdown files linked to from the root README.md file in Nixpkgs
- Replace the Contributing section with a link to where the table of contents has been moved.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244056
