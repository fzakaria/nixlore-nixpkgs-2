From: "metatoaster" <metatoaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.django-compressor: Enable more tests
Date: Tue, 16 Aug 2022 01:31:28 +0000
Message-ID: <186298.c1216043962@nixpkgs.nixlore.dev>
In-Reply-To: <186298@nixpkgs.nixlore.dev>
References: <186298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186298#issuecomment-1216043962
X-GitHub-Login: metatoaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commenting out the tests prematurely actually hid a very critical problem - that `calmjs.parse` might also not have been imported correctly through the packages set up by Nix.  As I noted in calmjs/calmjs#63 packaging `calmjs` (or any other Python packages) on NixOS should ensure that they be installed correctly first before testing, or alternatively the `PYTHONPATH` _must_ be set up correctly such that the raw sources be tested, and that don't blanket kill all the tests.  The reason this is complicated is because Python's namespace/package is used for `calmjs`, and OpenSUSE at one point produced broken packages which upset downstream users.  Please make sure the minimum set of test passed before this is merged.
