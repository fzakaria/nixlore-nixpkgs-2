From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clasp-common-lisp: disable cmake hook to restore waf build system
Date: Sun, 21 Nov 2021 09:02:14 +0000
Message-ID: <146845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146845
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change does not fix clasp build, but at least it makes the error
less confusing.

Before the change:

    cmake flags: ...
    CMake Error: The source directory "/build/source" does not appear to contain CMakeLists.txt.
    Specify --help for usage, or press the help button on the CMake GUI.

After the change:

    unhandled condition in --disable-debugger mode, quitting
    ; compilation unit aborted
    ;   caught 1 fatal ERROR condition
    Waf: Leaving directory `/build/source/build/boehm'
    Build failed

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146845
base-commit: b56d7a70a7158f81d964a55cfeb78848a067cc7d
