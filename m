From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland: 1.1.7 -> 1.1.9
Date: Sat, 20 Nov 2021 02:59:37 +0000
Message-ID: <138180.c974582121@nixpkgs.nixlore.dev>
In-Reply-To: <138180@nixpkgs.nixlore.dev>
References: <138180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138180#issuecomment-974582121
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there's no objections, I'll merge this in the next day or two, I'd love to have this and #145319 be in nixos-unstable soon to test all end-to-end.

Since the mentioned PR is on staging-next it would currently merge into master just before branch off of `21.11` (which was scheduled for today), wouldn't it be better to merge now to either master or staging-next to ensure both are on 21.11? (This is relatively on the non world-rebuilding side and staging next still has a long queue before merging and the time window for branch off after that merge might be very small)

> if #145319 is a dependancy for certain applications, we might want to wait on the merge until that hits master

It isn't, it is a dependency for getting many EGL applications working on wayland with nvidia which currently don't work. AFAIK during testing x11 is unaffected and wayland under nvidia is currently disabled and hidden under a module flag due to many rough edges. (WebGL, Steam and other direct Vulkan/OpenGL stuff not working being one of them)
