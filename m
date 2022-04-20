From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Wed, 20 Apr 2022 10:33:32 +0000
Message-ID: <158486.rc853983127@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc853460873@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc853460873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r853983127
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
> @@ -0,0 +1,54 @@
> [...]
> +{
> +  singularity-legacy = (callPackage ./template.nix rec {
> +    pname = "singularity-legacy";
> +    version = "3.8.6";
> +    projectName = "singularity";
> +
> +    src = fetchurl {
> +      url = "https://github.com/hpcng/singularity/releases/download/v${version}/singularity-${version}.tar.gz";

That means switching from the vendored sources to the unvendored (vanilla) ones, which is also permitted after this PR.

I'll adopt the change if it is the preferred way of packaging.
