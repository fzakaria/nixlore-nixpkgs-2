From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] singularity-tools: refactor and add definition-based image buider
Date: Tue, 04 Apr 2023 22:45:37 +0000
Message-ID: <224636.c1496692097@nixpkgs.nixlore.dev>
In-Reply-To: <224636@nixpkgs.nixlore.dev>
References: <224636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224636#issuecomment-1496692097
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Questions:
> 
> * What does runScript do?

It's the contents of the `runscript` script singularity uses when invoked by a `singularity run`.

> * What does runAsRoot do? Is it an analogy to the `setup` section in the Apptainer/Singularity definition file?

Not quite, it's executed inside the container via a chroot, but has the host store available. So it allows arbitrary setup of things outside of the nix store prior to instantiating the container specific store. This is analagous to dockerTools.

> * If we would like to make the `buildImage` interface consistent with that of `dockTools`, which builder are we going to align with? Key difference between Apptainer and Docker, IIUC:
>   
>   * Apptainer/Singularity images does not have layers
>   * Apptainer/Singularity images are usually run immutably, without daemon or process isolation.

Not sure how much isolation affects the process of building an image, more of a runtime thing. 

> * Should we replace `buildImage` with the definition-based implementation? Should we keep the sandbox-based implementation?
> * I'm personally optimistic about Apptainer's progress in unprivileged image building. We could hopefully build the image without additional virtualization eventually. Considering the current situation, is there a lighter `chroot`-like mounter to provide `/var/singularity/mnt/{container,final,overlay,session,source}`? Should we maintain the manually-image-composition script by @posch ([Beat singularity-tools up to shape #177908 (comment)](https://github.com/NixOS/nixpkgs/issues/177908#issuecomment-1495625986))?

One thing to consider is that many places have namespaces disabled so lighter alternatives are not possible. The squashfs approach of @posch is great and wasn't possible when I wrote the initial implementation, but runAsRoot isn't possible with this. This probably doesn't matter for a majority of use cases.
