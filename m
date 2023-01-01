From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sun, 01 Jan 2023 21:06:49 +0000
Message-ID: <158486.rc1059795067@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc1059690167@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc1059690167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r1059795067
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -0,0 +1,252 @@
> [...]
> +            cryptsetup # cryptsetup
> +            go
> +            squashfsTools # mksquashfs unsquashfs # Make / unpack squashfs image
> +            squashfuse # squashfuse_ll squashfuse # Mount (without unpacking) a squashfs image without privileges
> +          ]
> +          ++ lib.optional enableFakeroot privileged-un-utils
> +          ++ lib.optional enableNvidiaContainerCli nvidia-docker
> +        )

I moved them into an attribute `defaultPathInputs` to enable overriding through `.overrideAttrs`.

Real-world use case: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r1059794865
