From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/make-options-doc: link manpages
Date: Mon, 02 Jan 2023 13:40:06 +0000
Message-ID: <208762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208762
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See discussion in https://github.com/NixOS/nixpkgs/pull/207268#issuecomment-1362940973, see commits.

In the future we could consider generating the mapping dynamically as a `.nix` file, e.g. extracting the full list of systemd manpages from `pkgs.systemd.man`.

If this is merged, nixos-search will temporarily have double links in nixos options because it extracts them from `options.json` (where the links have already been inserted) and [re-applies](https://github.com/NixOS/nixos-search/blob/24bdbc97b3e58d7d2056b3ead8bf8a5994f774fa/flake-info/src/data/pandoc.rs#L48) the old `link-unix-man-references.lua` filter in the Docbook → HTML conversion. Most browsers should handle this fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208762
base-commit: 6ae49bc1077fae05b9ab2fae63e2cbb3047b9ff4
