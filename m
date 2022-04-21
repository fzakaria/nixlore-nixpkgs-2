From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Thu, 21 Apr 2022 08:27:51 +0000
Message-ID: <158486.c1104865584@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1104865584
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a singularity-tool patch with `singularity-tool.buildImage` taking in an optional attribute `singularityPackage`. Considering that the image building and running process of the three upstreams are basically the same, it should be alright for them to share the same toolbox.

This is great, we can deal with divergence in behaviour when it happens.

> `programs.apptainer` sounds like a good idea. However, `apptainer` has a symlink at `$out/bin/singularity` by default. Should we add an option or something to get rid of that, so users can have both modules together?

I think this is a good idea and would lean towards removing the symlink by default. Maybe we don't even need an option? The symlink seems to be a backwards compatibility kludge anyway, which we don't need when we have legacy available.

> By the way, I also have implemented a `.def` file generator and a definition-based image builder inside the `singularity-tool`. Should they be sent in this PR, or should I open a new one afterward?

Let's do it in a different PR.

> By the way, what should we do to let users install the suided and non-suided singularity / apptainer side by side?

Do you think this will happen in practice? If you have SUID version you can always invoke namespaces with command line flags.
