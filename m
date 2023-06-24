From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: remove vendored libraries (qt, etc)
Date: Sat, 24 Jun 2023 10:45:12 +0000
Message-ID: <239557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239557
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some cuda packages come with vendored copies of libraries that are already available in nixpkgs. These vendored libraries still require patching their Runpaths, their presence reduces determinism, and breaks "deep replacement" (i.e. nixpkgs' feature allowing to ensure that everything in a package set uses the same revision of a dependency). For instance, `cudaPackages_12.nsight_compute` ships `libQt6Multimedia.so.6`, which otherwise is available as:

```
❯ nix-locate libQt6Multimedia.so.6
qt6.qtmultimedia.out                                  0 s /nix/store/2biw72z3w0wqf1b56ps041hhcmpndp6n-qtmultimedia-6.4.2/lib/libQt6Multimedia.so.6
```

Cf. https://github.com/NixOS/nixpkgs/pull/238341

Tasks
---

- [ ] Look into deleting these vendored libraries and re-linking their reverse dependencies against nixpkgs alternatives

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239557
