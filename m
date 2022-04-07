From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Thu, 07 Apr 2022 13:10:38 +0000
Message-ID: <167016.c1091717652@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1091717652
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * I'm a bit confused how cudnn works under this new model. Will `cudaPackages.cudnn_8_3_2` and `cudaPackages.cudnn_8_1_1` exist simultaneously? Will versions incompatible with the parent CUDA version be marked as broken?

Yes, it's possible that a package set (so for a certain toolkit version) provides multiple cudnn versions. Note one of them will always be selected as the default. We probably should also do this for cutensor, when the need arises.

>     * After this PR is merged, I'm assuming the goal is to migrate everyone onto using the individual redist packages and away from `cudaPackages.cudatoolkit`?

IMO it is preferable to pass in the package sets, but, I don't find it really important here since it's only about one package and the sets are tiny. There isn't really anything that can go wrong here by not passing in the package set.
