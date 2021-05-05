From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: EOL kernel, out of date, unstable.
Date: Wed, 05 May 2021 22:59:21 +0000
Message-ID: <121767.c833102213@nixpkgs.nixlore.dev>
In-Reply-To: <121767@nixpkgs.nixlore.dev>
References: <121767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121767#issuecomment-833102213
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While generally the bcachefs patchset applies just fine throughout all patches of a minor (in semantic version speak), it is specific to that minor and usually needs work to be adapted to it. Kent only maintains a singular minor on top of which bcachefs is developed. All older minors would either have a severely outdated version of bcachefs or would need rebasing work. The latter is true for minors newer than the current as well.

The current state of the bcachefs upstream however is that it is branched off from when a new minor is released, meaning it does not receive changes from newer patch versions. What I have done for myself is to apply the bcachefs patchset on top of the most recent patch version of that minor in nixpkgs and it has never not applied cleanly, or produced issues that did not also occur on the upstream version.

In conclusion I recommend that if nixpkgs continues to provide a bcachefs-enabled kernel it adopt the same method.

My problem with the bcachefs-enabled kernel in nixpkgs is twofold:
1) It gets pulled in automatically by specifying bcachefs as a filesystem, which does not allow for the user to be educated on the risk they are taking in using that filesystem.
2) A newer version of the bcachefs patchset often renders filesystems unmountable, leading to serious disruption. So any updates to the version of the bcachefs patchset should be undertaken by the user, and not happen automatically simply by changing their revision of nixpkgs.
