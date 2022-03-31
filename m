From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudnn: 7.6.5 -> 8.3.2
Date: Thu, 31 Mar 2022 18:52:49 +0000
Message-ID: <166533.c1084983987@nixpkgs.nixlore.dev>
In-Reply-To: <166533@nixpkgs.nixlore.dev>
References: <166533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166533#issuecomment-1084983987
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes:
* I uncovered an issue with cupy where it would pull in both cudatoolkit_11_5 and cudatoolkit_11_4. This was bc `cutensor_cudatoolkit_11 = cutensor_cudatoolkit_11_4;` instead of overriding with cudatoolkit_11. I fixed this in https://github.com/NixOS/nixpkgs/pull/166533/commits/d7f9d3a6db3968b26a240ca3b6025663eb1cf7db. To avoid this failure in the future I added asserts in cupy/default.nix to double check that we're using consistent cudatoolkit versions across all of our dependencies.
* cudatoolkit_11 was pointing to cudatoolkit_11_6 due to https://github.com/NixOS/nixpkgs/pull/165021. This has already been fixed on master (https://github.com/NixOS/nixpkgs/pull/166359), but not on staging. I fixed in https://github.com/NixOS/nixpkgs/pull/166533/commits/259ac51d2f66425880ff094822dee6a01f4acab1 and added a comment noting the dangers of updating cudatoolkit_11.
* cutensor is currently at 1.3.1, but the latest version is 1.5.0. Refraining from updating in this PR.
* cupy is currently at 10.2.0, but the latest version is 10.3.0. Refraining from updating in this PR.
