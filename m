From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Mon, 01 Mar 2021 08:18:05 +0000
Message-ID: <112477.c787751409@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-787751409
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

things I had to patch:

- the .git directories in the mix-deps drv were non-deterministic, thus breaking build
  - copied some code from nix-prefetch-git to make them deterministic
- afterwards mix was complaning there was no git command
  - added git via beamDeps
- mix was complaning the git deps were out of sync with the lock
  - i made it stop complaning about things being out of sync using a patch to elixir
- it was trying to wrap some of the executables that weren't executable
  - i made it stop doing that

you can view the diff at https://github.com/happysalada/nixpkgs/compare/fix_build_mix...mkg20001:fix_build_mix
