From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sat, 16 Mar 2024 19:57:36 +0000
Message-ID: <178717.rc1527241332@nixpkgs.nixlore.dev>
In-Reply-To: <178717.patch.112c3d5ecd3a@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev> <178717.patch.112c3d5ecd3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#discussion_r1527241332
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/oci-tools/default.nix b/pkgs/build-support/oci-tools/default.nix
> @@ -72,7 +72,7 @@
>        set -o pipefail
>        mkdir -p $out/rootfs/{dev,proc,sys}
>        cp ${config} $out/config.json
> -      xargs tar c < ${writeReferencesToFile args} | tar -xC $out/rootfs/
> +      xargs tar c < ${writeReferenceClosureToFile args} | tar -xC $out/rootfs/

@spacekookie How did you made it to feed `writeReferencesToFile` a list? Is `args` meant to be a list or a path?

My best guess is that the singleton were flattened into the list assigned to `exportReferencesGraph`, causing the result to be identical to that with a single path passed.
