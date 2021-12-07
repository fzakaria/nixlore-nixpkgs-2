From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/29] rPackages: CRAN and BioC update
Date: Tue, 07 Dec 2021 07:56:02 +0000
Message-ID: <149281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149281
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CRAN & BioC update, lots of fixes. 

1.3% failure rate: https://hydra.nixos.org/jobset/nixpkgs/r-updates

Notable commits:

- rPackages.buildRPackage: set built-timestamp to epoch

This makes builds deterministic.

- rPackages: disable hydra on annotations/experiments

These sets of packages just fetch data: these are unlikely to fail
and increase cache size significantly. Disabling to reduce resource
usage on hydra.

- rPackages: allow overriding of platforms

As we're now building on aarch64 in addition to x86, we need a way
to disable packages that do not work on aarch64.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/149281
base-commit: dabc9af4f0c49a160e7dcda0d9e1a6052bd39804
