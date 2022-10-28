From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 28 Oct 2022 21:17:55 +0000
Message-ID: <192548.rc1008495173@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc992824942@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc992824942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r1008495173
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -104,34 +123,25 @@ stdenv.mkDerivation rec {
> [...]
> -    # Install config.h, which is not currently handled by `make install-headers`
> -    cp gen/config.h "$out/include/gap"
> -
> -    mkdir -p "$out/bin" "$out/share/gap/"
> -
> -    echo "Copying files to target directory"
> -    cp -ar . "$out/share/gap/build-dir"
> +    # make install creates an empty pkg dir. make check requires a tst dir.

Thanks for testing and sorry for not doing it earlier. I appreciate the suggestion but I worry that `-l ";$srcdir"` might be equivalent to testing the build-dir version of GAP, in the sense that a GAP test run might succeed by finding things in `$srcdir` (other than `tst/`) that it wouldn't on a normal test run.

I also want to keep the package as lean as possible, but the default GAP 4.12.1 install takes 759MB, and just 6MB of those come from the `tst` directory. The current version of the package is heavier because it ships the full build dir (802MB), including the `tst` subdirectory. Therefore, I am inclined to postpone this improvement to have more time to experiment, leaving a TODO pointing to this discussion, mostly because I will still be pretty busy until next week. If further experimentation leads to the conclusion that testing the build-dir version of GAP is fine (which is likely!), I can just move the testrun from `installCheckPhase` to `checkPhase`, not ship the `tst` directory and avoid the problem altogether.

The `-DSYS_DEFAULT_PATHS` tip is interesting and I appreciate the information! Wrappers are very common in Nix land, though, and I want to investigate if this would break a [content-addressed build](https://www.tweag.io/blog/2020-11-18-nix-cas-self-references/) of GAP. Therefore, I probably will investigate both improvements at once in the near future.

I hope postponing these improvements doesn't give the wrong impression. I really appreciate the feedback and will act  on the feedback in the near future.
