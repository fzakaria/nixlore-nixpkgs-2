From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.clion: `$LD_LIBRARY_PATH` leaks into projects as path to search libraries to link
Date: Thu, 14 Oct 2021 03:26:16 +0000
Message-ID: <141593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141593
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

JetBrains editors run with `$LD_LIBRARY_PATH=${stdenv.cc.cc.lib}:...` which result in project built under the editors (i.e. `make` in `clion`'s terminal) always picks up `libstdc++.so.6` from `stdenv.cc.cc.lib`.
Even if the project is using for example `gcc11Stdenv`.
This result in ABI conflict when the build executable runs, because other components - which built using `nix-build`, outside clion - use `libstdc++.so.6` from `gcc11Stdenv.cc.cc.lib`

```
/nix/store/7zrjn2j9z86s2ba6gw9dcj1g96crg1xz-gcc-9.2.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.29' not found (required by /nix/store/7rf5ciclwwzig5fjiv6bxnprbk9xb1ag-gtest-1.11.0/lib/libgtest.so.1.11.0)
```

https://github.com/NixOS/nixpkgs/blob/5724f5205cce3470f877ae3b807ea459c820ecd9/pkgs/applications/editors/jetbrains/common.nix#L79-L82

### Steps To Reproduce
Steps to reproduce the behavior:
well, this might be tricky to prepare a small project

### Expected behavior
`stdenv.cc.cc.lib` needed to support `clion` itself, should not leak into projects it edits

### Screenshots
![](https://imgur.com/QAIHCe9.png)

### Additional context
I suspect `libsecret` and `libnotify` in `$LD_LIBRARY_PATH` are problematic too

introduced in https://github.com/NixOS/nixpkgs/pull/24526 https://github.com/NixOS/nixpkgs/pull/36246 https://github.com/NixOS/nixpkgs/pull/47656 https://github.com/NixOS/nixpkgs/pull/134616

### Notify maintainers
@miltador @edwtjo 


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141593
