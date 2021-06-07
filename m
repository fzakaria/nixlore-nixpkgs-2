From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Mon, 07 Jun 2021 12:30:50 +0000
Message-ID: <125948.c855884511@nixpkgs.nixlore.dev>
In-Reply-To: <125948@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#issuecomment-855884511
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can try emitting a warning on stderr from the wrapper and check how visible that is later this week.

---
It seems the right component to make sure people know what's going on with KVM would actually be Nix and the handling of the `kvm` system feature there.

We could make sure it works and takes the permissions of the build user into account. This seems to be the code for detecting the system feature:
https://github.com/NixOS/nix/blob/7c90552879da4d1df99b50c85e94201981e60123/src/libstore/globals.cc#L128-L130

I have not tested this yet because somehow my VM without `/dev/kvm` also has the `kvm` feature.

I think the way to enable non-accelreated execution should be manually adding the `kvm` system feature. That's already how it normally works right now, execpt for the edge case addressed in this PR.

To make things more clear to users
- assuming the `kvm` system feature check works and
- determines you don't have a usable KVM

it could explicitly prompt you to either
- install KVM and set the permissions in a workable way so Nix picks it up or
- add it to the system features manually and accept the performance pentalty.

That way at least as part of a build things only take the slower route if you set some deliberate action after a prompt that informs you about the consequences.

(There is also some code which suggests that supplementary groups should actually stick to the build users here:
https://github.com/NixOS/nix/blob/b10256af51dfa929e8f916414d6f021dd45f2e1e/src/libstore/build/local-derivation-goal.cc#L1901-L1902, but from testing while looking into https://github.com/NixOS/nixpkgs/issues/124371 it seems that this is at least not working for all confirgurations of the build sandbox.)

I'm thinking about opening an issue about this whole `kvm` system feature topic on Nix if people think that makes sense.
Some relevant discussion about how that feature is handeled: https://github.com/NixOS/nix/issues/2964#issuecomment-504097120
