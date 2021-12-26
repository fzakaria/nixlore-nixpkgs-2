From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octoprint not building on unstable/master for aarch64-linux due to sarge test failing
Date: Sun, 26 Dec 2021 14:28:55 +0000
Message-ID: <152226.c1001191316@nixpkgs.nixlore.dev>
In-Reply-To: <152226@nixpkgs.nixlore.dev>
References: <152226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152226#issuecomment-1001191316
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some further information:

`Python39Packages.sarge` doesn't build on aarch64-linux either:
```
nix build github:NixOS/nixpkgs/nixos-unstable#python39Packages.sarge
error: builder for '/nix/store/rilwkgdy2sqb9dpr55l42vnwva2j12y2-python3.9-sarge-0.1.7.drv' failed with exit code 1;
       last 10 log lines:
       >   /build/source/test_sarge.py:374: DeprecationWarning: invalid escape sequence \
       >     parse_command_line('abc \ "def"')
       >
       > <unknown>:374
       >   <unknown>:374: DeprecationWarning: invalid escape sequence \
       >
       > -- Docs: https://docs.pytest.org/en/stable/warnings.html
       > =========================== short test summary info ============================
       > FAILED test_sarge.py::SargeTest::test_timeout - subprocess.TimeoutExpired: Co...
       > ============= 1 failed, 58 passed, 2 warnings in 76.40s (0:01:16) ==============
       For full logs, run 'nix log /nix/store/rilwkgdy2sqb9dpr55l42vnwva2j12y2-python3.9-sarge-0.1.7.drv'.
```
notice the same `nix log` path..

When looking at sarge I noticed a version bump from 0.1.7 to 0.1.7.post1 not long ago.
Updating sarge locally enables me build sarge, as well as octoprint.

I'll post a PR later on today with an updated sarge.
