From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: Fortran: disable format hardening
Date: Thu, 26 May 2022 10:41:50 +0000
Message-ID: <174709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174709
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Disable format hardening when compiling Fortran code.

Otherwise, these warnings are emitted:
command-line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
command-line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
'-Werror=' argument '-Werror=format-security' is not valid for Fortran

Fixes #27218

###### Things done

(done with this commit applied on master)

- Built `getdp` (which previously failed) on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Not sure what else to do. This change shouldn't cause any regressions (cc.langFortran is only true for gfortran)..

---
GitHub: https://github.com/NixOS/nixpkgs/pull/174709
base-commit: e8a8945108156e3382562cb257fea26e9ac585ec
