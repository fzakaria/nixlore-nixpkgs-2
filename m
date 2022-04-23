From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sat, 23 Apr 2022 07:33:57 +0000
Message-ID: <158486.rc856862825@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc853466919@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc853466919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r856862825
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +    src = fetchurl {
> +      url = "https://github.com/hpcng/singularity/releases/download/v${version}/singularity-${version}.tar.gz";
> +      sha256 = "sha256-u1o7dnCsnHpLPOWyyfPWtb5g4hsI0zjJ39q7eyqZ9Sg=";
> +    };
> +  }).overrideAttrs (oldAttrs: {
> +    meta = oldAttrs.meta // (with lib; {
> +      description = oldAttrs.meta.description + " (leagacy version before renaming)";

Just want to make them distinguishable when performing `nix search`. I can simply remove it if it sounds redundant or over-engineered.

As for the `projectName`, it is used to tell if the singularity package is called `singularity` or `apptainer`. It cannot be used to distinguish between `singularity-legacy` and `singularity-ce`, which are maintained by different organizations.
