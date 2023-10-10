From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [23.05] erofs-utils: 1.6 -> 1.7
Date: Tue, 10 Oct 2023 20:30:50 +0000
Message-ID: <256937.c1756180359@nixpkgs.nixlore.dev>
In-Reply-To: <256937@nixpkgs.nixlore.dev>
References: <256937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256937#issuecomment-1756180359
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking at https://hydra.nixos.org/build/237624179, which showed "timed-out" with two failed constituents, one of them being the hibernate test. Right now though that page shows a successful build.

Did this build get restarted or such and then it succeeded?

The hibernate test still fails on my local machine with the same error message as what I was originally seeing on hydra.
The gitlab test, which also uses `useNixStoreImage` and has `writableStore = false`, also fails locally and bisects to the same commit.

I think there's some impurity, potentially related to the kernel version of the host system or such, that affects the build. I'll try to investigate further.
