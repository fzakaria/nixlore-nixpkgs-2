From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camlboot: init unstable-2021-09-08
Date: Sun, 19 Sep 2021 19:09:26 +0000
Message-ID: <138519.c922521704@nixpkgs.nixlore.dev>
In-Reply-To: <138519@nixpkgs.nixlore.dev>
References: <138519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138519#issuecomment-922521704
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Neat!
> 
> I'm running a build now, but it's kinda slow because the parallelism seems limited. It's only running 4 `./interp` calls at a time even though my NIX_BUILD_CORES is 32, do you know why that might be?

I've not yet been able to complete a build on my laptop (hence the draft), but `./interp` uses all 8 threads of my CPU.

EDIT: after a while the number of instances of `./interp` drops down to 4 then 3, then it goes back up to 5. My best guess is that the bottleneck here is the dependencies between files. Maybe @Ekdohibs will have more insight on what's going on?
