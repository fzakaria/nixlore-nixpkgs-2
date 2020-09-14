From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on OpenCL render
Date: Mon, 14 Sep 2020 05:43:32 +0000
Message-ID: <97401.c691824691@nixpkgs.nixlore.dev>
In-Reply-To: <97401@nixpkgs.nixlore.dev>
References: <97401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97401#issuecomment-691824691
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @danieldk If you have a chance, could you elaborate on how you did this in nixos?:
> 
> > If I compile the blender derivation with a mesa built against llvmPackages_11, I don't get the segfault.
> 
> I understand that it's not the permanent fix, but I'm quite curious to try it.

I modified nixpkgs in-place, but you could do something like:

```
mesa-rocm = mesa.override { llvmPackages = llvmPackages_rocm; };
```

And then:

```
blender-rocm = blender.override { mesa = mesa-rocm; };
```

A more proper solution would be to switch to a `llvmPackages_rocm`-built Mesa for `/run/opengl`. I do have a branch for this:

https://github.com/danieldk/nixpkgs/commits/mesa-rocm

or the two commits:

https://github.com/danieldk/nixpkgs/commit/48b866ebb6c27b1897d92ae65ca69b8b83e89009
https://github.com/danieldk/nixpkgs/commit/4ff2ccbee86201e35e24d38765d05bd5639a6644

But I ran into another issue in Blender, and I didn't have time to investigate. The system (including GNOME, etc.) worked fine with Mesa built with llvmPackages_rocm.
