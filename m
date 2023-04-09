From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] singularity-tools: refactor and add definition-based image buider
Date: Sun, 09 Apr 2023 21:23:34 +0000
Message-ID: <224636.rc1161342629@nixpkgs.nixlore.dev>
In-Reply-To: <224636.rc1160279847@nixpkgs.nixlore.dev>
References: <224636@nixpkgs.nixlore.dev> <224636.rc1160279847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224636#discussion_r1161342629
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -109,14 +81,280 @@ rec {
> [...]
> +        done
> +        mkdir -p "''${SINGULARITY_ROOTFS}/bin"
> +        "${coreutils}/bin/ln" -s "${runtimeShell}" "''${SINGULARITY_ROOTFS}/bin/sh"
> +        mkdir -p "''${SINGULARITY_ROOTFS}/usr/bin"
> +        "${coreutils}/bin/ln" -s "${coreutils}/bin/env" "''${SINGULARITY_ROOTFS}/usr/bin/env"
> +      '';
> +      environment = {
> +        PATH = "${lib.makeBinPath contents}:\${PATH:-}";

> great chance that they don't support hard links

I guess I don't really care if they're extracted as copies on the host (in fact, only one would be extracted, and the other would get hidden), as long as they are represented as hardlinks inside the image that we create.

>  I added squashfuse to the defaultPath and wrapper PATH of both apptainer and singularity along with the version bump

Awesome! I should have a look tomorrow!

> Let's make it land on the stable release of Nixpkgs

Sounds great! But just in case it takes longer, we can and should backport later
