From: "Dessix" <Dessix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_2.cudatoolkit: init at 12.2.0
Date: Mon, 03 Jul 2023 21:43:27 +0000
Message-ID: <240457.c1619181373@nixpkgs.nixlore.dev>
In-Reply-To: <240457@nixpkgs.nixlore.dev>
References: <240457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240457#issuecomment-1619181373
X-GitHub-Login: Dessix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker All items mentioned above are failures present prior to this PR, for `12.0` and `12.1`. They appear to be caused by the CUDA team's in-progress rework replacing `cudatoolkit` with the various single-subject packages, which seems to be incomplete based on the above.

I've reworked the PR slightly to un-vendor QT6, which will at least partially solve #239557, but several items (`CollectX`, `neko`) remain which may be targets for total removal.

This PR brings 12.2 to the same state as 12.1 and 12.0; further fixes are likely candidate targets for the CUDA team's larger-scoped rework, as I was unable to untangle the `build-cuda-redist-package.nix` relation (or lack thereof) with `common.nix`.
