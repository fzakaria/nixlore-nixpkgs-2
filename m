From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudnn: 8.3.0 -> 8.3.2
Date: Thu, 17 Mar 2022 19:54:16 +0000
Message-ID: <164338.c1071311855@nixpkgs.nixlore.dev>
In-Reply-To: <164338@nixpkgs.nixlore.dev>
References: <164338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164338#issuecomment-1071311855
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which attribute should the users of `cudatoolkit-11.6` use for `cudnn`?

Sadly, none. I'm basing this off of NVIDIA's official version constraints. There's sort of a policy question here: How strictly should we track upstream's version constraints? As you note, it is possible to smudge those constraints in certain scenarios and it "seems to work." My personal inclination atm is to wait for a new cuDNN release that officially supports CUDA 11.6 because
* Diverging from the official version constraints mean that the responsibility of testing cuDNN/CUDA combos falls on us, as opposed to upstream. That increases our maintenance burden and makes it that much more difficult when debugging issues, eg "Is X failing bc of this cuDNN/CUDA combo, or just bc the code is broken?". Reporting issues to NVIDIA upstream is also a lot easier if it occurs within their stated constraints.
* Users can still override the official version constraints if they so desire. The package will still evaluate, just with `meta.broken` set. And that can be overridden as well with only a little fuss.

> Some package set maintainers may complain about the effort it takes to update and validate urls and hashes, but I think mkSrc is a step in good direction. This is because we can follow up with discarding this confusing cudnn_${cudnn-ver}_cudatoolkit_${cuda-ver} pattern and instead have a single overridable cudnn that chooses the sources and does all the checks

Thanks! Yeah, I'm hoping that this is a step in the right direction. Dealing with these version constraints is a huge mental burden normally so it's nice to have the system help you out here and there.
