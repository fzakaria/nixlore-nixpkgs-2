From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] haskell: update package set
Date: Sat, 15 May 2021 09:14:44 +0000
Message-ID: <122719.c841627840@nixpkgs.nixlore.dev>
In-Reply-To: <122719@nixpkgs.nixlore.dev>
References: <122719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122719#issuecomment-841627840
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann @maralorn I have two things I wanted to ask you guys.

-   It looks like `test-writers` (which is in `mergeable`) is failing on Darwin:
    
    - https://hydra.nixos.org/build/142924779
    - https://hydra.nixos.org/build/142598199
    - https://hydra.nixos.org/build/142598199/nixlog/17
  
    I think we should definitely avoid having things in `mergeable` that don't actually belong in mergeable.  Before merging this PR to `master`, if `test-writers` isn't fixed on Darwin, I'd like to mark `test-writers` as broken on Darwin, or just completely (temporarily?) remove it from our `mergeable` job.

-   We still have about 400 failed jobs on the `haskell-updates` jobset on Hydra, but most of them are on aarch64 or darwin: https://hydra.nixos.org/eval/1670116.

    I'd like to merge this PR in to `master` by 2021-05-20 (which should give us a day of padding before the branch-off).  Before merging this PR in, I'm guessing we should mark these packages as not supported on the platforms they are failing on?  Do you guys have any good ideas of how to do this other than basically manually?

    I merged in https://github.com/NixOS/nixpkgs/pull/122806, but that was only a few packages.

    _edit_: I imagine we do have enough information in the `hydra-report.hs` script to generate at least something for `unsupported-platforms`.
