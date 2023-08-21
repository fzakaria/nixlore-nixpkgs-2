From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Cargo packages
Date: Mon, 21 Aug 2023 21:24:08 +0000
Message-ID: <249306.c1687064216@nixpkgs.nixlore.dev>
In-Reply-To: <249306@nixpkgs.nixlore.dev>
References: <249306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249306#issuecomment-1687064216
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: I can't reproduce the bug anymore so I give up trying to solve it.

The above fix worked for building the cargo packages however when I rebuilt my nixos-configuration it threw an error about not being able to build openssh. So, with the power of nix I decided to change my nixpkgs input to version 23.05. It builds successfully. After a few days I do a test for another project and realise I just built a package with unstable nixpkgs that I wasn't supposed to be able to build. Suspicious of that I change my configuration back to nixos-unstable and for some reason it built without issues. Since then it has been working as expected but my "corrupted?" generations where causing issues just by existing so I removed them and did a garbage collect. This whole experience was baffling as I was expecting "reproducibility" but felt like I was on Arch linux again.

If this issue ever becomes relevant again I would like to leave the record that it might have happened because I had a lot of packages pulled from cachix but I removed a some substituters from my configuration, so I could imagine that this was kind of messing up dependencies because they suddenly had different hashes when the original cachix packages were expected. In other words I believe my some packages didn't receive the directive to rebuild so they were expecting the cached dependencies but instead received bleeding edge versions with hotfixes.
