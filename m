From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] legendary-gl: 0.20.1 -> 0.20.6
Date: Sun, 31 Jan 2021 19:06:19 +0000
Message-ID: <110823.c770432660@nixpkgs.nixlore.dev>
In-Reply-To: <110823@nixpkgs.nixlore.dev>
References: <110823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110823#issuecomment-770432660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand this @SuperSandro2000 . Obviously you have put a lot of thought into this, so there must be something I'm missing

I copied this from jonringer and added an automated way to check the build logs for it.

> The next version has tests

The maintainer should check the release notes and if there are new tests adjust the package to execute them.

pythonImportsCheck checks for missing packages which catches most of the bugs. If the package is more complicated and requires patching than the maintainer should test it properly anyway.

For example if we switch from PyPi to GitHub sources we do not want tests to be executed if they wheren't run before and have potentially failing tests.

And the default way we execute tests with setuptools is phasing out anyway and most test suites require pytest.
