From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS application are unable to find OpenGL drivers
Date: Wed, 22 Jul 2020 18:35:40 +0000
Message-ID: <93489.c662617552@nixpkgs.nixlore.dev>
In-Reply-To: <93489@nixpkgs.nixlore.dev>
References: <93489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93489#issuecomment-662617552
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> I'll try to clear the confusion. There are in a fact 3 parts of a driver:
> [snip]

Thanks for the info. Well, this explains why LLVM pipe is always available.

> 
> 
> I think VMware is just the original author of the llvmpipe driver: it has nothing to do with virtualisation.

Didn't think otherwise, since it was after the vendor label

> 
> > ...the applications just fall back to llvmpipe (meaning, no GPU used at all):
> 
> Can you check you don't have the `LIBGL_ALWAYS_SOFTWARE` variable set to true? Maybe you did some testing and forgot to remove it.

No effect.

> 
> You should also try forcing nouveau by setting `GALLIUM_DRIVER=nouveau` and check with glxinfo.

`glxinfo` errored out, same error message as if I wrote `GALLIUM_DRIVER=nonexistent glxinfo`. Same with `amdgpu`.


But, I managed to partially fix the problem. Or rather, Nix did it for me. Since `glxinfo` found amdgpu worked at the newer graphically glitching Mesa, I thought that perhaps changing the order of the drivers would resolve the graphical glitches without having to downgrade Mesa.
`services.xserver.videoDrivers = [ "nouveau" "amdgpu" "radeon" "cirrus" "vesa" ];`, commented out the OpenGL package override and ran `nixos.rebuild boot`.

The rebuild downloaded so much stuff that I suspect it constitutes almost everything I've installed so far. Then I realised that I had added another channel since the last rebuild, so it apparently wanted to update the binaries to match with the Nix store.

After rebooting, there were no graphical glithes. `glxinfo` says `amdgpu`, so Nouveau wasn't found (wasn't either with the glitching OpenGL). So it seems the system update fixed the glitches. Thanks!

Even with only the integrated GPU, I'm seeing much better gaming performance. Since the discrete GPU is NVIDIA, does this mean specifying an unfree driver to `services.xserver.videoDrivers` or is there something else I could try?
