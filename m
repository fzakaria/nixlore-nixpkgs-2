From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11_beta: 530.41.03 -> 535.43.02
Date: Sat, 03 Jun 2023 23:41:24 +0000
Message-ID: <235036.c1575264741@nixpkgs.nixlore.dev>
In-Reply-To: <235036@nixpkgs.nixlore.dev>
References: <235036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235036#issuecomment-1575264741
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it tested...  

I installed blender, and in the Preferences -> System -> Cycle Render Devices, I have the option to use None, CUDA, and Optix (HIP unsupported).

I downloaded https://studio.blender.org/characters/5f1ed640e9115ed35ea4b3fb/showcase/1/ and use frames 1-10 as my benchmark.

With the eevee render, which uses OpenGL and doesn't require CUDA, the frame render time was approximately 7.5 seconds per frame (1920x1080, FFMpeg output).

With Cycle set to CUDA, and the render engine set to Cycle, using my RTX 3080, the frame render time was approximately 6 seconds per frame.

Setting the Cycle to Optix, the system crashed with the following message on the console while trying to render:
```
free(): invalid pointer

Aborted (core dumped)
```
