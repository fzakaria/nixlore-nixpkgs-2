From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Tue, 24 May 2022 08:07:58 +0000
Message-ID: <158486.rc880192243@nixpkgs.nixlore.dev>
In-Reply-To: <158486.rc854217611@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.rc854217611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r880192243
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

> thinking should we then expose `apptainerWithoutSuid` attributes so that these are cached by `hydra`?

I don't get it. Do you mean exposing a version of apptainer built with `withoutSuid = false`? or `passthru = { inherit withoutSuid; };`
