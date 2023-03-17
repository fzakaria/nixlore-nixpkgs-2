From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcmd: init at 0.15.3
Date: Fri, 17 Mar 2023 18:14:54 +0000
Message-ID: <221699.c1474227768@nixpkgs.nixlore.dev>
In-Reply-To: <221699@nixpkgs.nixlore.dev>
References: <221699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221699#issuecomment-1474227768
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* On order, please move:
  - vendorSha256 to after `src`.
  - subPackages to configure phase.
* To fix tests:
  - Error: mkdir /homeless-shelter: permission denied
  - On preCheck, use: `export HOME=$(mkdir -d)`
* Shell completion is missing. (bash, zsh, fish are available)
* Version (output) is wrong.
* Version test is missing.
* `runHook InstallPhase` at `postInstall` is wrong because: (1) only installPhase (not postInstall) needs the hook (2) first letter of installPhase should be lowercase. I suggest you remove it.
* Suggested new description:
  - "A command line tool for working with Microsoft SQL Server, Azure SQL Database, and Azure Synapse";

For next PRs, please add a reviewer/commiter per time, and when unanswered for some interval add a new one.
