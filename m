From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tensorflow: update to 2.3.0
Date: Fri, 28 Aug 2020 06:28:36 +0000
Message-ID: <95824.c682352373@nixpkgs.nixlore.dev>
In-Reply-To: <95824@nixpkgs.nixlore.dev>
References: <95824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95824#issuecomment-682352373
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's 16 commits. `h5py`, gets changed as well, and tensorflow_1 has a dependency on it through keras

Ah right! Checking Hydra:

- arviz fails because tensorflow1 fails.
- baseline fails, because gym fails due to a missing wheel dependency or wrong constraint.
- clifford fails, due to a missing wheel dependency or wrong constraint.
- dm-sonnet fails because tensorflow1 fails.
- edward fails because tensorflow1 fails.
- graph_nets fails because tensorflow1 fails.
- hickle fails because astropy is missing as a dependency (or has wrong contraints).
- mask-rcnn fails because tensorflow1 fails.
- optuna fails because the import check for the datatable dependency fails
- phonopy fails because spglib is missing as a dependency (or has wrong contraints).
- pymc3 fails because tensorflow1 fails.
- pywick fails because hickle fails.
- rl-coach is already marked broken.
- sumo fails because phonopy fails.
- tensorflow fails because it requires an older version of numpy

Of course, the h5py bump could have caused extra breakage that we do not see for the existing reasons.
