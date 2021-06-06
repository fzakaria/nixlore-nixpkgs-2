From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/test-driver: normalize the python entrypoint
Date: Sun, 06 Jun 2021 17:19:21 +0000
Message-ID: <125979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125979
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation

This PR implements for the nixos vm test script: defaults by env variables overridable via cli flags.

- test scripts can be passed as paths argument to the `nixos-test-driver` script, e.g. for quick debugging of test scripts
- in theory, other env variable (in addition to the test script) can be overriden with cli flags (don't have a direct compelling use case for it, but let's give the operator maximum freedom) -- and cli flag docs for free with `--help`
- add `--interactive` flag, so that we can "declutter" the code path a bit for interactive sessions.

##### Use Cases

- Later: `--loging-config` flag to configure custom `logging.Filter()` for more human parseable logging output
- Iterate on the testscript in a local copy and spare a full nix rebuild in the "inner development cycle" with `./result/bin/nixos-test-driver ./path/to/testscript` ( nice! :wink: )

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125979
base-commit: 88e451423f6ed220190edb026ed7ef453e9c0fa7
