From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: eukleides: (How) is mktexlsr(.pl) in texlive supposed to be invoked?
Date: Fri, 07 May 2021 22:08:01 +0000
Message-ID: <122118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122118
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While looking into the `eukleides` package for ZHF, it looks like the build has started failing after the texlive update from 2019 to 2020.

In its Makefile, `eukleides` calls mktexlsr, which, in texlive-2019, is on the PATH and lives below the `texlive-combined-2019` store directory.
However, in texlive-2020, `mktexlsr.pl` resides in a separate `texlive-texlive-scripts-56579` directory.
Is this script supposed to be called from other derivations, or would that not work with the way Nix handles TeX anyway?
If it should work, how can I access the right path from another derivation?

@veprbl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122118
