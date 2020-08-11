From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: add a section about enabling OpenCL for Intel GPUs
Date: Tue, 11 Aug 2020 10:58:13 +0000
Message-ID: <95086.c671877834@nixpkgs.nixlore.dev>
In-Reply-To: <95086@nixpkgs.nixlore.dev>
References: <95086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95086#issuecomment-671877834
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have the following GPU in an 8th generation Intel mobile CPU:
> [...]
> Now I'm trying to verify the GPU is being recognized.
> [...]
> No dice. I'm on Wayland (Sway), but that shouldn't matter, right?

Could you `strace clinfo` to see if anything strange jumps out?

I just realized that we maybe missing one important piece in this manual. The user probably needs to be in the `video` group to get proper access to the device node. Is your user in the `video` group?

> Edit: Adding `intel-ocl` makes it work. So I'm not sure if the manual entry is correct?

`intel-compute-runtime` should work on the newest generations and is open source.
