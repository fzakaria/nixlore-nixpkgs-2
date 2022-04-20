From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Wed, 20 Apr 2022 16:25:44 +0000
Message-ID: <158486.rc854332327@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc854217611@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc854217611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r854332327
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/template.nix b/pkgs/applications/virtualization/singularity/template.nix
> @@ -0,0 +1,163 @@
> [...]
> +, src
> +, projectName # "apptainer" or "singularity"
> +  # These cannot be correctly override with `overrideAttrs`
> +, vendorSha256 ? null
> +, deleteVendor ? false
> +, proxyVendor ? false
> +, doCheck ? true
> +, withoutSuid ? true # Required to run containers without suid

@SomeoneSerge AFAIK, the `programs.singularity` NixOS module is meant to enable user to have a setuid-ed singularity package, which is only achievable with admin intervention.

As a unprivileged build, the plain Nix package of singularity should contain the build option to opt out the suid feature, or it won't be able to run images without `sudo`. This was a bug fixed in this PR.
