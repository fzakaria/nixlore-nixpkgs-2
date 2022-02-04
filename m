From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: v1.22.3+k3s1 -> 1.23.3+k3s1
Date: Fri, 04 Feb 2022 08:36:35 +0000
Message-ID: <158089.rc799258878@nixpkgs.nixlore.dev>
In-Reply-To: <158089.patch.02f8cd56dcd9@nixpkgs.nixlore.dev>
References: <158089@nixpkgs.nixlore.dev> <158089.patch.02f8cd56dcd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158089#discussion_r799258878
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -124,127 +139,72 @@ let
> [...]
> -  src = builtins.filterSource (path: type: false) ./.;
> +  src = k3sRepo;
> +  subPackages = [ "cmd/k3s" ];
> +  proxyVendor = true;
> +  vendorSha256 = "sha256-8Yp9csyRNSYi9wo8E8mF8cu92wG1t3l18wJ8Y4L7HEA=";
> +
> +  patches = [
> +    ./patches/0001-Remove-build-from-package-cli.patch

It's unfortunate there's still patches since these are a recipe for conflicts / build errors when we update.

What I'm saving with these patches is:

1. Duplicating [this complicated-ish](https://github.com/k3s-io/k3s/blob/5fb370e53e0014dc96183b8ecb2c25a61e891e76/scripts/package-cli#L10-L42) set of steps in `preBuild` below
2. Duplicating [this complicated](https://github.com/k3s-io/k3s/blob/5fb370e53e0014dc96183b8ecb2c25a61e891e76/scripts/download#L55-L131) set of steps for packaging traefik fully. That could also be duplicated of course.

I'm not totally happy with having these patches, but I don't have a better idea. I like this more than effectively vendoring those bits of code in directly.
