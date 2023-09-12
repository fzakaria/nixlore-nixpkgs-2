From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boost: Taming the boost / modularize libraries?
Date: Tue, 12 Sep 2023 16:52:52 +0000
Message-ID: <254792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254792
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Maybe not a "bug" in the classical sense, but at least a complexity issue hitting `nixpkgs` maintenance. Small bugfixes to one of `boost`'s many libraries lead to massive rebuilds for `nixpkgs`, even though it's not necessary to achieve reproducibility. For example, this can be seen here (https://github.com/NixOS/nixpkgs/pull/254578), where @ofborg attests a huge amount of packages requiring a rebuild, even though only `boost::phoenix` was changed. From `boost` itself, only `boost::log`, `boost::spirit` and `boost::msm` use that library (`boost::numeric`, `boost::type_erasure` and `boost::range` could be added if we also count examples and tests), though. Similarly, it can be expected that most of the packages where a rebuild is triggered also don't actually use `boost::phoenix`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Apply a small patch to an even more seldomly used `boost` library in `pkgs.boost`
2. Trigger a rebuild of all reverse dependencies according to `nixpkgs`
3. Watch it build for a possibly long time (depending on available build hardware)

### Expected behavior
Only packages that actually use the patched library get rebuilt.

### Additional context
`boost` itself has switched to modular development of the individual libraries some time ago. Many distributions also split `boost` libraries into separate packages. Modularization of the libraries could also improve the situation for `nixpkgs`. With separate packages for the libraries, reverse dependencies could import just the libraries they actually use, avoiding having to be rebuilt when other libraries are changed. If the situation described for `boost::phoenix` also applies to more libraries, it could also make sense to move examples and/or tests into separate `nixpkgs` packages, further reducing unnecessary interdependencies.

### Notify maintainers

@hjones2199

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-82-generic, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254792
