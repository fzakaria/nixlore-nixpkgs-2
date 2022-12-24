From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-disk-image: documentation, UEFI variables recording, improved determinism
Date: Sat, 24 Dec 2022 11:49:12 +0000
Message-ID: <207038.rc1056805067@nixpkgs.nixlore.dev>
In-Reply-To: <207038.patch.22adcaa4491d@nixpkgs.nixlore.dev>
References: <207038@nixpkgs.nixlore.dev> <207038.patch.22adcaa4491d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207038#discussion_r1056805067
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/makediskimage.section.md b/doc/builders/images/makediskimage.section.md
> @@ -0,0 +1,181 @@
> [...]
> +Image preparation phase will produce the initial image layout in a folder:
> +
> +- devise a root folder based on `$PWD`
> +- preparing the contents by copying and restoring ACLs in this root folder
> +- load in the Nix store database all additional paths computed by `pkgs.closureInfo` in a temporary Nix store
> +- run `nixos-install` in a temporary folder
> +- transfer from the temporary store the additional paths registered to the installed NixOS
> +- do fancy computations for the size of the disk image based on the apparent size of the root folder

```suggestion
- compute the size of the disk image based on the apparent size of the root folder
```
