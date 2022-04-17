From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: includes missing edk2-aarch64-code.fd on aarch64-darwin
Date: Sun, 17 Apr 2022 22:51:37 +0000
Message-ID: <163015.c1100962295@nixpkgs.nixlore.dev>
In-Reply-To: <163015@nixpkgs.nixlore.dev>
References: <163015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163015#issuecomment-1100962295
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Sorry, I responded to your comment on my issue in the upstream repo but I must have accidentally cleared this notification at the same time.

> So is there another solution/approach to this problem?

That we want to have in the nixpkgs repo today, no.

A few points:

- This isn't a nixpkgs specific issue, it is a "not homebrew" issue.
- It has been broken for nixpkgs users since upstream first added `podman machine` a year ago and AFAIK I was the first person to tell upstream about it a few weeks ago.
- `podman machine` works on linux as well so I assume this needs to be fixed in other places besides `options_darwin_arm64` and the patch would also need to be applied on `aarch64-linux`. (applying it unconditionally would be better to avoid breakage, may actually be necessary if upstream supports aarch64 vm on x86_64?)
- Adding `qemu` to the `podman` closure is exactly what we're trying to avoid by using the wrapper. We could patch it in via the wrapper but `podman machine`/`qemu` can get into a broken state anyway which why `qemu` isn't already included in the wrapper.
- I very strongly believe that if we add this patch we'll end up carrying some variation of it indefinitely.
- Carrying a patch invites more patches. Currently I have seven `podman` patches for darwin/linux that I could make a case for adding here, all of which could (and should) be fixed upstream.
- `podman` is just one tool, `buildah`, `cri-o`, `skopeo` and others are all fast moving projects built on the same libraries and share the same config. Quite often a change to one should also be applied to the others to either fix the same problem or just to avoid causing different behaviour. (not relevant for this change at the moment but carrying a patch for one does add overhead for the other tools)

So while I appreciate that you're trying to fix what seems a relatively simple problem, long term maintainability is a significant concern.
