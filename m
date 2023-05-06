From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove KVM assumption
Date: Sat, 06 May 2023 17:54:32 +0000
Message-ID: <229361.c1537191574@nixpkgs.nixlore.dev>
In-Reply-To: <229361@nixpkgs.nixlore.dev>
References: <229361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229361#issuecomment-1537191574
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your interesting contribution, please follow the CONTRIBUTING guide and rename the PR title accordingly and same for your commit messages.

FWIW, such changes are too big to be landed in the future days, you will have to wait for the branch-off after 23.05, also, it would be a good thing to have a Hydra jobset to perform regression testing on your changes to ensure you did not break the tests for whatever edge case reason.

On the contents, I think you are missing a lot of occurrences of `qemu_kvm`, I'd move the change inside of `qemu_kvm`, rename `qemu_kvm` treewide, then we need to discuss the removal of `requiredSystemFeatures` for `runInLinuxVM`.

Ideally, building images should not require a VM at all, but unfortunately, supporting all our usecases seems not feasible even with LKL. Let's put this as an orthogonal problem.

On the dynamic detection, it seems like what we would like is `preferredSystemFeatures` and indeed a large warning print seems a good idea.
I'm not sure how you would bump the deadline dynamically though unfortunately, it's Hydra's area and I believe this to be quite thorny at the moment.

> A better approach would be to set the deadline based on machine speed -- otherwise who is to say that my cloud vCPU or random-old-machine won't violate the timeout.

You are right but in the meantime, we are experiencing less issues **with KVM** rather than **without**, except if you do suggest a major change in the buildfarm system to take into account the machine speed and its busyness, I don't think it's a realistic change (to not use KVM).
