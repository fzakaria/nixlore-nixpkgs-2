From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sat, 18 Jun 2022 20:31:41 +0000
Message-ID: <158486.rc901013174@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901013174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -0,0 +1,199 @@
> [...]
> +  # All three projects provide vendored source tarball
> +  # so we set vendorSha256 = null;
> +  # One who use unvendored source can override this
> +  # with `override`
> +  inherit vendorSha256 deleteVendor proxyVendor;
> +
> +  # apptainer and singularity-ce both want to reference Go
> +  # to compile the extensions when building container images

```suggestion
  # go is used to compile extensions when building container images
```
