From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: 8.9 -> 9.2
Date: Tue, 01 Dec 2020 02:37:21 +0000
Message-ID: <101447.c736178388@nixpkgs.nixlore.dev>
In-Reply-To: <101447@nixpkgs.nixlore.dev>
References: <101447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101447#issuecomment-736178388
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An update: https://github.com/collares/nixpkgs/tree/sage-update has only three failing test files at the moment: 

- `src/sage/interfaces/tests.py`: tests for ecl's behavior when both stderr and stdout get redirected to /dev/full. I tried to apply `write_error.patch` (see commit) but it didn't fix the edge case.
- `src/doc/en/thematic_tutorials/sandpile.rst` and `src/sage/sandpiles/sandpile.py`: for both files, the dict printing order is "wrong" (1, 2, 3, 0 instead of 0, 1, 2, 3) locally. I suspect some ordering problem causes the pretty printers for `SandpileConfig` and `SandpileDivisors` to not use the `_sorted_dict_pprinter_factory('{', '}')` pretty printer that was registered for dicts in `src/sage/doctest/forker.py`.

@omasanori If I fix the remaining failures before the weekend, is it OK for me to submit a new PR for review? You did most of the work and of course I would mention that in the PR. It would be completely understandable if you wanted to submit it yourself, so I am fine with waiting too.
