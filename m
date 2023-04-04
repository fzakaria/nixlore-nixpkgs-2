From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] singularity-tools: refactor and add definition-based image buider
Date: Tue, 04 Apr 2023 11:44:31 +0000
Message-ID: <224636.c1495826982@nixpkgs.nixlore.dev>
In-Reply-To: <224636@nixpkgs.nixlore.dev>
References: <224636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224636#issuecomment-1495826982
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Questions:
*   What does runScript do?

*   What does runAsRoot do? Is it an analogy to the `setup` section in the Apptainer/Singularity definition file?

*   If we would like to make the `buildImage` interface consistent with that of `dockTools`, which builder are we going to align with? Key difference between Apptainer and Docker, IIUC:
    *   Apptainer/Singularity images does not have layers
    *   Apptainer/Singularity images are usually run immutably, without daemon or process isolation.

*   Should we replace `buildImage` with the definition-based implementation? Should we keep the sandbox-based implementation?

*   I'm personally optimistic about Apptainer's progress in unprivileged image building. We could hopefully build the image without additional virtualization eventually. Considering the current situation, is there a lighter `chroot`-like mounter to provide `/var/singularity/mnt/{container,final,overlay,session,source}`? Should we maintain the manually-image-composition script by @posch (https://github.com/NixOS/nixpkgs/issues/177908#issuecomment-1495625986)?

Cc: @jbedo @SomeoneSerge @dmadisetti
