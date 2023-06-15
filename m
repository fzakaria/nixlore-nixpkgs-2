From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap: point bootstrap sources to tarballs.nixos.org
Date: Thu, 15 Jun 2023 03:46:55 +0000
Message-ID: <232576.rc1230389070@nixpkgs.nixlore.dev>
In-Reply-To: <232576.patch.cede8c0f3bb6@nixpkgs.nixlore.dev>
References: <232576@nixpkgs.nixlore.dev> <232576.patch.cede8c0f3bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232576#discussion_r1230389070
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27102,6 +27102,7 @@ with pkgs;
>      inherit (stdenv) buildPlatform hostPlatform;
>      inherit lib config;
>    });
> +  minimal-bootstrap-sources = callPackage ../os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix { };

[There are no Hydra builds of `minimal-bootstrap-sources` yet.](https://hydra.nixos.org/search?query=minimal-bootstrap-sources)

In order to get a Hydra build you need to:

1. merge a PR that has the line above
2. wait for Hydra to build it
3. then submit a separate PR which references that Hydra build.

The second PR is the one that should use the template @lovesegfault referenced.

Also, the provenance of builds on `tarballs.nixos.org` is a big deal.  You should delete the fetchurl of `https://github.com/emilytrau/bootstrap-tools-nar-mirror/` so it isn't anywhere in the nixpkgs repo at the commit from which Hydra builds the narball.  Otherwise it's going to raise circularity suspicions.
