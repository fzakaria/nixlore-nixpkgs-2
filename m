From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/binfmt: Add support for using statically-linked QEMU
Date: Mon, 15 Aug 2022 17:27:26 +0000
Message-ID: <160802.c1215444071@nixpkgs.nixlore.dev>
In-Reply-To: <160802@nixpkgs.nixlore.dev>
References: <160802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160802#issuecomment-1215444071
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the status of this?

I ran into the need for `aarch64` containers ([to try and reproduce](https://github.com/EmbarkStudios/rust-gpu/issues/889#issuecomment-1215514515) some weird `ar` archive corruption/format mismatch), and [ended up rebasing this PR](https://github.com/eddyb/nixpkgs/commits/binfmt-qemu-static) (of note is `guestAgentSupport` that was added after this PR, and I also ended up adding a commit for `numaSupport = false;` - not sure why that's only a problem now?).

For the limited testing needs I have I can probably just keep rebasing if I need to update, and just disable the `binfmt` config once I no longer need it - but it would be great to land this functionality in nixpkgs.

**EDIT**: heh, didn't really need this, [turns out the real issue was a much weirder "high UID/GID" thing](https://github.com/EmbarkStudios/rust-gpu/issues/889#issuecomment-1216417974), not specific to any architecture - but I'll keep my branch around if it helps anyone.
