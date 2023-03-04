From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix the nixpkgs manual, build it on lib changes
Date: Sat, 04 Mar 2023 12:27:46 +0000
Message-ID: <219488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219488
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/219235 broke the nixpkgs manual because it introduced `lib.strings.asciiTable`, an attribute set, and the code for generating lib function locations naively recurses into attribute sets to determine what subsets we have. See also https://github.com/NixOS/nixpkgs/issues/116472#issuecomment-1377236109

This wasn't detected because we don't build the nixpkgs manual when `lib` changes. This PR addresses that, and hides `asciiTable` for now (I don't think it should be exposed anyway).

The workflow change won't affect this PR but I can confirm it builds locally.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/219488
base-commit: 6918910b4ff796fe93503543f6f6064c0227857a
