From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cloudcompare:_2.11.0_=E2=86=92_2.11.2?=
Date: Wed, 28 Oct 2020 12:41:11 +0000
Message-ID: <101879.c717906562@nixpkgs.nixlore.dev>
In-Reply-To: <101879@nixpkgs.nixlore.dev>
References: <101879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101879#issuecomment-717906562
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just wonder, what is the reason to keep comment with list of submodules?

@sikmir Two main reasons:

* To make clear that / why the derivation doesn't depend on e.g. `libE57Format` from nixpkgs. It's a common issue in nixpkgs to be surprised that some tool didn't get e.g. a security fix even though the corresponding package was fixed. That's why it's useful to point out explicitly that the package vendors a dependency that we also have in nixpkgs.
* To explain why the package may have more dependencies than stated in its README.

It's true that one can conclude it from the upstream repo, but `fetchSubmodules` can easily go unnoticed to a drive-by contributor that may not follow indirections, so making it visible at first look in the derivation can avoid additional work.
