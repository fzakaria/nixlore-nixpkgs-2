From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cudatoolkit: switch to autoPatchelf
Date: Wed, 05 Apr 2023 13:33:06 +0000
Message-ID: <178440.c1497494461@nixpkgs.nixlore.dev>
In-Reply-To: <178440@nixpkgs.nixlore.dev>
References: <178440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178440#issuecomment-1497494461
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MrFoxPro Hey-hey, и Вам доброго дня!
> 
> First off, I see that you're linking to `nvidia_x11` directly, which is something we try to avoid in nixpkgs: we deploy `libcuda.so` at `/run/opengl-driver/lib`, because it's driver-dependend. You might want to replace that with `autoAddOpenGLRunpathHook`.
> 
> As for the libnvrtc error and whether it's not being found or being rejected by the dynamic linker, we'll need to see more logs. I'd start with running xmrig with `LD_DEBUG=libs` environment variable set. The error could indeed be related to this PR, because we're now setting Runpaths more consistently. The only regression we have noticed ourselves so far is one linked from the pytorch PR. Obviously, though, we can only really see how we affect packages that are in nixpkgs, and we can sometimes break things out-of-tree even if we're careful 🙃
> 
> I also see that there is an `xmrig` derivation in nixpkgs, only without cuda support yet. Maybe you could open a PR adding CUDA support to that derivation, and we could navigate from there?

I'm not sure about `/run/opengl-driver/lib`. Does this exist only when `hardware.opengl.enable`is true? I mean I'm running miner on my machine headlessly and starting fake xserver only for overclocking via nvidia-settings, so I'm not sure why this option should be mandatory then.
