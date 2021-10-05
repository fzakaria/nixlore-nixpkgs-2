From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bpftrace: 0.13.0 failing to build
Date: Tue, 05 Oct 2021 14:06:27 +0000
Message-ID: <140358.c934446884@nixpkgs.nixlore.dev>
In-Reply-To: <140358@nixpkgs.nixlore.dev>
References: <140358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140358#issuecomment-934446884
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found that reverting [`1bfa488` (#131618)](https://github.com/NixOS/nixpkgs/pull/131618/commits/1bfa488b1cd55db5cee714a320375a02d33f5279) fixes the build, and have narrowed it down to changes between `v0.3` and `v0.4.0` of `libbpf`. I've yet to figure out why this is happening, however. I'm unsure if `libbpf` just broke API compat and it's on `bpftrace` to correct this, `bcc`, or how we build and pin all of these things.

Depending on how things turn out, we may need to vendor a copy of `bcc` and/or `libbpf` specifically for `bpftrace`, or at least until all the latest releases are compatible with each other. We should probably take care to at least keep the version of `libbpf` in sync with what `bcc` is expecting.

I'll report back if I make further progress on this.
