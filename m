From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Sat, 15 May 2021 16:09:17 +0000
Message-ID: <123046.r660369837@nixpkgs.nixlore.dev>
In-Reply-To: <123046@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#pullrequestreview-660369837
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Most commit messages should start with `pythonPackages` or `python3Packages`. All Python packages should have explicit tests, i.e. set `checkPhase` or use `pytestCheckHook` (unless you set `doCheck = false` for some reason), and use `pythonImportsCheck`.

You might also want to look into doing hardening the systemd unit. Take inspiration from other modules or read https://www.freedesktop.org/software/systemd/man/systemd.exec.html#Sandboxing, https://www.freedesktop.org/software/systemd/man/systemd.resource-control.html#IPAddressAllow=ADDRESS%5B/PREFIXLENGTH%5D%E2%80%A6, and https://www.freedesktop.org/software/systemd/man/systemd.resource-control.html#DevicePolicy=auto%7Cclosed%7Cstrict.
