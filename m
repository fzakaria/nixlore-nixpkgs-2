From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310Packages.openmm: causes ImportError when imported before other modules
Date: Thu, 06 Apr 2023 09:47:29 +0000
Message-ID: <224831.c1498783102@nixpkgs.nixlore.dev>
In-Reply-To: <224831@nixpkgs.nixlore.dev>
References: <224831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224831#issuecomment-1498783102
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am afraid it is the override of stdenv and gfortran. The override became necessary due to https://github.com/NixOS/nixpkgs/pull/217481 and https://github.com/NixOS/nixpkgs/issues/216577 and I am afraid for the moment I cannot fix both this issue and #216577 until the upstream problems are gone.

However, #216577 only hits you if you compile the OpenCL kernels, so if disabling OpenCL in OpenMM is an option for you, you should be able to use plain `stdenv` and `gfortran` and work around the python import issue.
