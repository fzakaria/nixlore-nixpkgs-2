From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.matrix-nio: 0.15.2 -> 0.18.0, update build system and dependencies
Date: Thu, 06 May 2021 18:09:38 +0000
Message-ID: <121942.c833746507@nixpkgs.nixlore.dev>
In-Reply-To: <121942@nixpkgs.nixlore.dev>
References: <121942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121942#issuecomment-833746507
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pantalaimon also needs a bump (currently it fails due to the version of matrix-nio being too new compared to the requirements upper bound, I can take care of that once a new release has been cut (the bump to matrix-nio depdency is already done on master) https://github.com/matrix-org/pantalaimon/commit/73f68c76fb05037bd7fe71688ce39eb1f526a385

result of nixpkgs-review
```bash
$ nix-env -f /home/michael/.cache/nixpkgs-review/pr-121942/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit c044015b74f132b05e4da56e513d2556f8ddc7ce
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/michael/.cache/nixpkgs-review/pr-121942/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages added:
python38Packages.python-socks (init at 1.2.4) python39Packages.python-socks (init at 1.2.4)

15 packages updated:
electrum matrix-commander-unstable matrix-synapse mirage pantalaimon python38Packages.aiohttp-socks (0.3.9 → 0.6.0) python38Packages.matrix-nio (0.15.2 → 0.18.0) python3.8-mautrix-signal python3.8-signedjson python38Packages.unpaddedbase64 (1.1.0 → 2.1.0) python3.8-weechat-matrix python39Packages.aiohttp-socks (0.3.9 → 0.6.0) python39Packages.matrix-nio (0.15.2 → 0.18.0) python3.9-signedjson python39Packages.unpaddedbase64 (1.1.0 → 2.1.0)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/michael/.cache/nixpkgs-review/pr-121942/build.nix
builder for '/nix/store/mwqqrbfz261yyxpkbhk6s6rggagikn30-pantalaimon-0.8.0.drv' failed with exit code 1; last 10 log lines:
  glibPreInstallPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  Processing ./pantalaimon-0.8.0-py3-none-any.whl
  Requirement already satisfied: attrs>=19.3.0 in /nix/store/hmr5wz58f5qc8dw7v4l53yj1ah2rpq7k-python3.8-attrs-20.3.0/lib/python3.8/site-packages (from pantalaimon==0.8.0) (20.3.0)
  Requirement already satisfied: cachetools>=3.0.0prompt_toolkit>2<4 in /nix/store/c1h8nmp8b1ysr2db38i31plkz5bmyq4c-python3.8-cachetools-4.2.1/lib/python3.8/site-packages (from pantalaimon==0.8.0) (4.2.1)
  Requirement already satisfied: peewee>=3.13.1 in /nix/store/l5hdrplzyhzz72fwqipv79p9ha083qvp-python3.8-peewee-3.13.3/lib/python3.8/site-packages (from pantalaimon==0.8.0) (3.13.3)
  ERROR: Could not find a version that satisfies the requirement matrix-nio[e2e]<0.16,>=0.14 (from pantalaimon)
  ERROR: No matching distribution found for matrix-nio[e2e]<0.16,>=0.14
[1/5/16 built (1 failed), 353/354 copied (756.3/757.7 MiB), 148.9 MiB DL] building matrix-synapse-1.32.2 (installCheckPhase):   FederationReaderOpenIDListenerTests
[1/5/16 built (1 failed), 353/354 copied (756.3/757.7 MiB), 148.9 MiB DL] building matrix-synapse-1.32.2 (installCheckPhase):
[1/5/16 built (1 failed), 353/354 copied (756.3/757.7 MiB), 148.9 MiB DL] building matrix-synapse-1.32.2 (installCheckPhase):
cannot build derivation '/nix/store/n83sdfgvyb6iqzxx9xcgj9hhgx5i3va4-env.drv': 1 dependencies couldn't be built
error: --- Error -------------------------------------------------------------------------------------------------------- nix
build of '/nix/store/n83sdfgvyb6iqzxx9xcgj9hhgx5i3va4-env.drv' failed

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/121942

1 package failed to build:
pantalaimon
```
