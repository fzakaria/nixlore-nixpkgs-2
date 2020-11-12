From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: pythonPackages: normalize attribute names, fixes #49691
Date: Thu, 12 Nov 2020 19:16:53 +0000
Message-ID: <96586.c726284232@nixpkgs.nixlore.dev>
In-Reply-To: <96586@nixpkgs.nixlore.dev>
References: <96586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96586#issuecomment-726284232
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a working regex now. I am by no means a regexpert so I welcome any improvements.

Right now, the following names are allowed:
- `numpy`
- `numpy_1`
- `numpy_1_2_30`
- `_2to3`
- `numpy-foo-bar_1_2_30`

Not allowed are:
- `numpy_foo`
- `numpy_foo_bar`
- `numpy_foo_bar_1`

It means variants need to be moved away from the top-level, to the `passthru` of the original package. That also means they typically will not be built by Hydra.
