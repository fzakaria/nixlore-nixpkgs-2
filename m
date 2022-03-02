From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Python updates 2022-03-02
Date: Wed, 02 Mar 2022 21:46:30 +0000
Message-ID: <162538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a major python update cycle that we do every once in a while. The last major update cycle started around mid-january (https://github.com/NixOS/nixpkgs/pull/154969).

https://hydra.nixos.org/job/nixpkgs/python-updates/tested#tabs-constituents

Things to watch out for:
- AWS packages (`awscli`, `boto3`, `botocore`, `moto`) package have very narrow version constraints
- Updates of `hypothesis` can be fragile for a huge number of package tests
  - 6.39.0 caused issues with pytest-asyncio, downgraded to 6.38.0
- `slackclient` before version 3.0, after that it's called `slack-sdk`, they're two distinct packages
  - false update dropped

Evaluations will appear shortly over at https://hydra.nixos.org/jobset/nixpkgs/python-updates.

The previous cycle can be found in #160067.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/162538
base-commit: dc0ec4b5242fda6c545bcf81e921c446d83c7978
