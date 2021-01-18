From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-next: new function to ease testing the newest kernels
Date: Mon, 18 Jan 2021 23:33:33 +0000
Message-ID: <98865.rc559835844@nixpkgs.nixlore.dev>
In-Reply-To: <98865.rc559132933@nixpkgs.nixlore.dev>
References: <98865@nixpkgs.nixlore.dev> <98865.rc559132933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98865#discussion_r559835844
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17908,6 +17908,22 @@ in
> [...]
> +  # Needs a `date` and a `sha256` argument. If version differs from `linux_testing` it also needs
> +  # `extraMeta.branch` and `extraMeta.rc`.
> +  linux_next = args: with lib; callPackage ../os-specific/linux/kernel/linux-next.nix (rec {
> +    extraMeta.branch = args.extraMeta.branch or linux_testing.meta.branch;
> +    extraMeta.rc = args.extraMeta.rc or (last (splitString "-" linux_testing.version));
> +    kernelPatches = args.kernelPatches or linux_testing.kernelPatches;
> +    sha256 = args.sha256 or lib.fakeSha256;
> +    version = args.version or (

After a bit of playing around the picture is clearer:
```.nix
{linux_next = args: with lib;
  let
    defaultArgs = {
      extraMeta.branch = linux_testing.meta.branch;
      extraMeta.rc = last (splitString "-" linux_testing.version);
      kernelPatches = linux_testing.kernelPatches;
      sha256 = fakeSha256;
    };
    combined = recursiveUpdate defaultArgs args;
    realArgs = { inherit version; } // combined;
    version =
      let branch = combined.extraMeta.branch + ".0";
          rc = combined.extraMeta.rc;
      in concatStringsSep "-" (
        # X.Y.0-rcZ-next
        [branch] ++ optional (rc != "") rc ++ ["next"]
      );
  in callPackage ../os-specific/linux/kernel/linux-next.nix realArgs;}
  ```
1. We need a `recursiveUpdate`to get all the _primary_ arguments right,
2. so we can calculate the `version` field for the final attributes.

If this is an easier to understand approach, I'll replace the code in the PR.
