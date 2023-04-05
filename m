From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cudatoolkit: switch to autoPatchelf
Date: Wed, 05 Apr 2023 13:48:42 +0000
Message-ID: <178440.c1497519351@nixpkgs.nixlore.dev>
In-Reply-To: <178440@nixpkgs.nixlore.dev>
References: <178440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178440#issuecomment-1497519351
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure about /run/opengl-driver/lib. Does this exist only when hardware.opengl.enableis true? I mean I'm running miner on my machine headlessly and starting fake xserver only for overclocking via nvidia-settings, so I'm not sure why this option should be mandatory then.

The name `hardware.opengl.enable` is historical legacy and subject to change: https://github.com/NixOS/nixpkgs/issues/141803. One is expected to use `hardware.opengl.enable` (and `videoDrivers = [ "nvidia" ]`, iirc) even in headless mode, so that programs from nixpkgs will know to use `libcuda.so` that is compatible with your system's driver. This does not imply enabling the X server. In fact, you don't necessarily need the X server even to use OpenGL (cf. EGL). For why we need to deploy `libcuda.so` impurely, cf. this comment: https://github.com/NixOS/nixpkgs/issues/224294#issuecomment-1494016185

But let's draft a PR and move the conversation there!

> just a meme :)

Alright, alright, I didn't mean to imply anything. Just that there are times when waving a white flag high above your head before approaching people is suddenly a very common sense thing to do, lest you catch friendly fire
