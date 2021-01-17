From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-next: new function to ease testing the newest kernels
Date: Sun, 17 Jan 2021 10:18:09 +0000
Message-ID: <98865.rc559133525@nixpkgs.nixlore.dev>
In-Reply-To: <98865.patch.67031d3c9f74@nixpkgs.nixlore.dev>
References: <98865@nixpkgs.nixlore.dev> <98865.patch.67031d3c9f74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98865#discussion_r559133525
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17908,6 +17908,22 @@ in
> [...]
> +    extraMeta.branch = args.extraMeta.branch or linux_testing.meta.branch;
> +    extraMeta.rc = args.extraMeta.rc or (last (splitString "-" linux_testing.version));
> +    kernelPatches = args.kernelPatches or linux_testing.kernelPatches;
> +    sha256 = args.sha256 or lib.fakeSha256;
> +    version = args.version or (
> +      let branch = extraMeta.branch + ".0";
> +          rc = extraMeta.rc;
> +      in with lib; concatStringsSep "-" (

`with lib;` is superfluous here, since it's already there in the top level of the function (`args: with lib;`)
