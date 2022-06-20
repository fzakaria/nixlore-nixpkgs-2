From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Mon, 20 Jun 2022 09:03:44 +0000
Message-ID: <158486.rc901427202@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc901013045@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc901013045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901427202
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -0,0 +1,199 @@
> [...]
> +, squashfsTools
> +  # Configurations
> +, pname
> +, version
> +, src
> +, projectName # "apptainer" or "singularity"
> +  # These cannot be correctly override with `overrideAttrs`
> +, vendorSha256 ? null

It currently doesn't work, at least when `{ vendorSha256 = null; }` is specified. See #86349.

The injection here is a workaround of that issue.
