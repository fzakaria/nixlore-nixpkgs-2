From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/87] Update haskellPackages including a bump of Hackage and Stackage pin
Date: Tue, 04 May 2021 01:02:52 +0000
Message-ID: <121627.c831628037@nixpkgs.nixlore.dev>
In-Reply-To: <121627@nixpkgs.nixlore.dev>
References: <121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121627#issuecomment-831628037
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of the three of us, I think I have the least experience with Hydra.

I just wanted to make sure I have at least somewhat of an understanding of Hydra's output.

So I took a look at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates to see what the current status is of this PR.

![image](https://user-images.githubusercontent.com/64804/116949954-99db9380-acbe-11eb-8544-c9a4fdc54c68.png)

It looks like there was a build one hour ago, which I'm guessing corresponds to the state of this PR (since @maralorn opened this PR over an hour ago).  

_edit_: Ah, yeah, you can see that as of right now the last commit to this PR is 81b5682, and in the `Input changes` column above, it lists commit 81b5682.

It appears that there are 35 jobs newly failing, and 9 jobs still failing.  Clicking on the red `35`, you're brought to this list of newly failing jobs:

https://hydra.nixos.org/eval/1667395

It appears that `jsaddle` is in this list, which is causing a bunch of other packages to also not compile.

I didn't realize this at first, but the packages with a red `X` are packages that actually have some sort of compile error, while packages with a black `X` just have a dependency that failed to compile.

There are a couple of other important packages in this list, like `hnix`, `yarn2nix`, `neuron`, `update-nix-fetchgit`, etc.  Since these are either maintained packages or top-level packages, we should ping the maintainers here in this PR, right?
