From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scikit: random segmentation faults in hydra (
Date: Fri, 07 May 2021 06:18:22 +0000
Message-ID: <121988.c834099142@nixpkgs.nixlore.dev>
In-Reply-To: <121988@nixpkgs.nixlore.dev>
References: <121988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121988#issuecomment-834099142
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From counting "." in the pytest logs, I think the segfault is in the 4313rd test in `test_common.py`. The name of this test is
```
sklearn/tests/test_common.py::test_estimators[NuSVC()-check_estimators_fit_returns_self(readonly_memmap=True)]
```
`readonly_memmap` seems fishy 🐟 . Exactly the kind of thing that would raise a segfault.
