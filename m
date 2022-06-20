From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Mon, 20 Jun 2022 08:39:14 +0000
Message-ID: <158486.rc901403114@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc901014484@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc901014484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901403114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
> @@ -20,40 +24,44 @@ rec {
> [...]
> -        result = vmTools.runInLinuxVM (
> -          runCommand "singularity-image-${name}.img" {
> +  buildImage =
> +    { name
> +    , contents ? [ ]
> +    , diskSize ? 1024
> +    , runScript ? "#!${stdenv.shell}\nexec /bin/sh"
> +    , runAsRoot ? null

I wasn't suggesting to remove but to improve it. If it runs commands then it should be named something like ``runCommandsAsRoot`` and default to empty string if not set.
