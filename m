From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gscan2pdf fails to build
Date: Sat, 31 Jul 2021 16:57:27 +0000
Message-ID: <132232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132232
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`gscan2pdf` fails to build

### Git bisect log
@sternenseemann 
```ShellSession
$ git bisect run bash -c 'nix build .#gscan2pdf'
$ git bisect log
git bisect start
# bad: [a15d1624c2beb685d1dee2a23836e1e74cb6c2e3] Merge pull request #132186 from lopsided98/buildbot-update
git bisect bad a15d1624c2beb685d1dee2a23836e1e74cb6c2e3
# good: [68e901c68446539165b19b227f51f7fc2b3655f9] pythonPackages.zopfli: 0.1.7 -> 0.1.8
git bisect good 68e901c68446539165b19b227f51f7fc2b3655f9
# bad: [91e6dbfa0a27b195eebc1ca1b788d44266b4ad65] Merge staging-next into staging
git bisect bad 91e6dbfa0a27b195eebc1ca1b788d44266b4ad65
# bad: [afe3fd192f12fe724fc878b384e7a84aa5235d2b] Merge staging-next into staging
git bisect bad afe3fd192f12fe724fc878b384e7a84aa5235d2b
# good: [d235056d6d6dcbd2999bd55fd120d831d4df6304] Merge pull request #119976 from sayanarijit/add/xplr
git bisect good d235056d6d6dcbd2999bd55fd120d831d4df6304
# good: [14f65f0dc595d132a4ec6f9e6cd604e04d0a2033] Merge pull request #116365 from omasanori/sage-9.3
git bisect good 14f65f0dc595d132a4ec6f9e6cd604e04d0a2033
# good: [cba5ac76a2be3228635528273bf2162e7b4b1586] qutebrowser: 2.2.0 -> 2.2.1
git bisect good cba5ac76a2be3228635528273bf2162e7b4b1586
# good: [d50819f1a17cdd661779d82c35d000eddb9a1ea0] Merge pull request #103381 from r-ryantm/auto-update/dcm2niix
git bisect good d50819f1a17cdd661779d82c35d000eddb9a1ea0
# bad: [f0290a5d27b290bf66e72f4e3793251aa9ebdd4d] Merge staging-next into staging
git bisect bad f0290a5d27b290bf66e72f4e3793251aa9ebdd4d
# bad: [92e261008932685898b190fb85cde129094210ba] Merge pull request #120107 from Luflosi/diffutils-use-pname
git bisect bad 92e261008932685898b190fb85cde129094210ba
# bad: [d4d49c1066a698ba618874ccd0054a7e9bb48970] Merge pull request #119717 from sternenseemann/libunwind-7.1.0
git bisect bad d4d49c1066a698ba618874ccd0054a7e9bb48970
# good: [2c82907da4492bd1dd92815ae82fe1efea6043d3] apple-sdk: generate SkyLight framework outputs
git bisect good 2c82907da4492bd1dd92815ae82fe1efea6043d3
# bad: [b2a1e04eed74af0be495ae078e12e5be97b89d1e] Merge remote-tracking branch 'upstream/staging-next' into HEAD
git bisect bad b2a1e04eed74af0be495ae078e12e5be97b89d1e
# bad: [e87d88d86c3f2d4f9f4eaea668ff88110d1325a2] Merge pull request #119625 from sternenseemann/binutils-force-prefix
git bisect bad e87d88d86c3f2d4f9f4eaea668ff88110d1325a2
# bad: [e75c5353bb337b8e8bacf02c7b369b1e897771b9] gdb: always set --program-prefix and pass --target
git bisect bad e75c5353bb337b8e8bacf02c7b369b1e897771b9
# bad: [acdc783418538f23cdfb671bc8fd4b1c076979bd] gcc*: always force --program-prefix and pass --target
git bisect bad acdc783418538f23cdfb671bc8fd4b1c076979bd
# bad: [ca9be0511b0661be5255dd1fe0b05c5eaf3e56d8] binutils-unwrapped: force targetPrefix if cross compiling
git bisect bad ca9be0511b0661be5255dd1fe0b05c5eaf3e56d8
# first bad commit: [ca9be0511b0661be5255dd1fe0b05c5eaf3e56d8] binutils-unwrapped: force targetPrefix if cross compiling
```

### Steps To Reproduce
```ShellSession
$ nix build .#gscan2pdf
```

### Expected behavior
`gscan2pdf` should build

### Notify maintainers

Maintainer information:
@pacien

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132232
