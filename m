From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: stable supports up to Linux 6.4
Date: Sun, 13 Aug 2023 05:46:33 +0000
Message-ID: <245561.c1676238802@nixpkgs.nixlore.dev>
In-Reply-To: <245561@nixpkgs.nixlore.dev>
References: <245561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245561#issuecomment-1676238802
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Silent downgrading is definitely not supposed to break anything by virtue of downgrading will always send you to the LTS kernel at least… Of course, reality is much more annoying than that, but if you are a user who needs a non-LTS kernel with ZFS, you are out of luck except if you buy into insecure kernels.

Yes, this is nice in theory, untrue in reality. For example: the `latestCompatibleLinuxPackages` change from 6.3 to 6.1 broke my display. I'm using an RDNA 3 card, and their support under 6.1 is pretty rough (needed several workarounds/hacks to get reasonably functional), while they're much better handled in 6.3. The **silent** part is particularly annoying: if I'd been warned about it, I could have re-instituted said workarounds prior to rebooting, rather than having to waste time debugging the apparently freshly-broken graphical output.

The preposition that using a recent, but EOL kernel is *automatically* insecure is a bit of an oversimplification. Whether or not there's any real risk in that depends on the user's threat model and the specific set of security patches that are lacking. It does seem clear that using an EOL kernel merits at least a warning, and probably explicit opt-in (via the existing `permittedInsecurePackages` mechanism, perhaps?), but the current eager removal policy is very aggressive and continues to cause issues for people.

As another option, distributions backporting security patches to EOL kernels isn't unheard of. But that would obviously present a maintenance burden to the kernel package maintainers, so understandable if that route isn't taken.
