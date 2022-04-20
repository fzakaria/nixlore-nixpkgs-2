From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Wed, 20 Apr 2022 16:33:59 +0000
Message-ID: <158486.c1104146591@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1104146591
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo

> Sorry only just saw this PR :/. Since apptainer is the successor to singularity, perhaps we should have a nixos `programs.apptainer`. There is also `singularity-tools` to consider, we could likewise introduce an `apptainer-tools`.

I have a singularity-tool patch with `singularity-tool.buildImage` taking in an optional attribute `singularityPackage`. Considering that the image building and running process of the three upstreams are basically the same, it should be alright for them to share the same toolbox.

`programs.apptainer` sounds like a good idea. However, `apptainer` has a symlink at `$out/bin/singularity` by default. Should we add an option or something to get rid of that, so users can have both modules together?

By the way, I also have implemented a `.def` file generator and a definition-based image builder inside the `singularity-tool`. Should they be sent in this PR, or should I open a new one afterward?
