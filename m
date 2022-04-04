From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 06:40:57 +0000
Message-ID: <167016.c1087174076@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1087174076
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mostly have a bunch of questions:
> 
>     * Where are the JSON manifests coming from? How do we retrieve these? It would be great if we could also have a script to generate them, or at minimum some documentation as to how to build these for new releases, etc.
> 
>     * Is there a reason to not collect all of the disparate packages as they exist today into a new folder structure a la `python-modules`? In other words, derivations are spread out today: cudatoolkit is in one directory, cuDNN is in another, same for cuTENSOR, etc. Could we collect all of those things into a common `cuda-packages` directory?
> 
>     * IIUC this abandons the old runfile way of building `cudatoolkit` in favor of the redist tarballs? If so, that's awesome!
> 
>     * I haven't tested this out locally yet... What do you see as the major blockers to moving forward with this?
> 
> 
> Ok, I have a million questions but I'll stop here for now!

- Will add a comment about the manifests. They are fetched from https://developer.download.nvidia.com/compute/cuda/redist/.
- Yes, files need to be moved. I tried not to break the old expressions hence why I kept them at different places, but yes, as soon as everything here is working, I'll move the expressions together.
- cudatoolkit is added in two ways, the old classic way, and the new redist way
- cudnn support for multiple versions needs to be fixed first. When that is done, I need to rename the set to `cudaPackages`, add aliases, and update all references. After that, or in the meanwhile, we can work on fixing the redist packages.
