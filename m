From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add CF Checker and its cfunits dependency
Date: Thu, 03 Dec 2026 01:04:31 +0000
Message-ID: <90606.c7363920334@nixpkgs.nixlore.dev>
In-Reply-To: <90606@nixpkgs.nixlore.dev>
References: <90606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90606#issuecomment-7363920334
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! These are rebase requirements from current master:
- `stdenv.lib` is gone, and `nix-instantiate -A python3Packages.cfunits` fails with `does not configure a format` (same for `cfchecker`); `pyproject = true; build-system = [ setuptools ];` fixes that.
- cfunits 3.2.7's `setup.py` fails on Python 3.14 with `No module named 'imp'`; 3.3.7 doesn't import `imp`, but it quotes `find_library("udunits2")` with double quotes, so the `postPatch` pattern needs updating.
- cfchecker doesn't evaluate on the default Python: `future` is marked unsupported on 3.14, and `cfchecks.py` imports `past.builtins` and `builtins`.
- The commit title says `cfunits: init at 2.3.7`, but the version is 3.2.7.
