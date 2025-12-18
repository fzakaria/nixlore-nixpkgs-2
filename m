From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] lxgw-fonts: init
Date: Thu, 18 Dec 2025 03:55:22 +0000
Message-ID: <471872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471872
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251218035522.2OAgPs0yQ4JDyjUwgMlUuMaDpVuTAlJa8sFgV_hUYvE@z>

This PR initializes the `lxgw-fonts` package collection, aiming to centrally manage fonts distributed by LXGW and provide more granular font variants.

Given that most fonts by lxgw are only distributed in ttf format, the current font package split is also based on ttf. However, considering that some fonts have numerous variants (e.g., the LXGW Wenkai series includes Light, Medium, Mono, and corresponding mono variants, as well as region variants like LXGW Wenkai GB and LXGW Wenkai TC; LXGW Bright also provides formats like woff and woff2 in addition to the aforementioned variants), further granularity for these fonts may introduce more management and usage complexities. It might be better to split them solely based on language variants. Additionally, more opinions from others on this matter are needed.

Currently, the classification of fonts is based on the [categories](https://github.com/lxgw/LxgwWenKai#%E6%9B%B4%E5%A4%9A%E9%9C%9E%E9%B9%9C%E7%B3%BB%E5%88%97%E5%AD%97%E4%BD%93) provided by lxgw, but some aspects are still unclear. So I added some personal thoughts (based on the upstream distribution by lxgw):

- wenkai-series: KaiTi font family, with the most variants. Except for the screen variant, the other variants (region and lite variants) each provide a single individual font and complete fonts (with `-full` suffix).
- xizhi-series: HeiTi (or sans-serif) and SongTi (or serif) font families. All the variants each provide only a single font.
- others: Except for bright{,-code} (only provide complete fonts) and fusionkai (for compatibility), the other variants each provide only a single font.

According to the characteristics of different categories, corresponding construction and update scripts were implemented specifically. Although this may not be favorable for updating individual packages, it achieves a certain balance between scalability and universality.

The complete list of fonts can be found at [here](https://github.com/lxgw/lxgw/blob/main/fonts.md) and archived fonts are not packaged. Most fonts can be automatically extracted from the release, while others (neoxihei-code, fusionkai and marker-gothic) are extracted from the source tree, and those fonts are maintained manually in update.sh.

Among them, the package containing the complete font was placed in a separate namespace to avoid potential conflicts.

I will add the relevant documents after the current plan is approved.

close #443663

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/471872
base-commit: 2a8f07406644e55a5dd4a6e7e8fe2231c914cc42
