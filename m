From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Mon, 20 Jun 2022 10:34:15 +0000
Message-ID: <158486.rc901512405@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc901014484@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc901014484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901512405
X-GitHub-Login: jbedo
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

That would make the interface different to dockerTools. We should try and keep them consistent, it's handy if everything works the same way. Empty string default would be more or less the same resulting image, just some extra mount juggling in the default case. If we want to keep things consistent with dockerTools then maybe we should make these changes to both singularity-tools and dockerTools in a separate PR.
