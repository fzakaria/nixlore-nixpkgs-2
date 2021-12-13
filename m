From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] patchelfUnstable: 2021-11-16 -> unstable-2021-12-07
Date: Mon, 13 Dec 2021 18:54:55 +0000
Message-ID: <150588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150588
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest git to gix build on `gcc-12` due to
missing headers:

    patchelf.cc:167:10: error: 'optional' in namespace 'std'
        does not name a template type
      167 |     std::optional<std::reference_wrapper<Elf_Shdr>> findSection2(const SectionName & sectionName);
          |          ^~~~~~~~
    patchelf.cc:42:1: note: 'std::optional' is defined
      in header '<optional>'; did you forget to '#include <optional>'?
       41 | #include "elf.h"
      +++ |+#include <optional>
       42 |

While at it switched to more common "unstable-YYYYMMDD" convention.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/150588
base-commit: 6d67e3016d8a617b30fbedaa0e7c2853df569dae
