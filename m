From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] arrow-cpp: 8.0.0 -> 9.0.0
Date: Thu, 04 Aug 2022 12:39:15 +0000
Message-ID: <185124.rc937730360@nixpkgs.nixlore.dev>
In-Reply-To: <185124.patch.574b3635a8a6@nixpkgs.nixlore.dev>
References: <185124@nixpkgs.nixlore.dev> <185124.patch.574b3635a8a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185124#discussion_r937730360
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -83,6 +83,10 @@ buildPythonPackage rec {
>      export PYARROW_PARALLEL=$NIX_BUILD_CORES
>    '';
>  
> +  # Builds the package twice: once for build_ext and once for bdist_wheel. This
> +  # seems to be the only way to run the tests
> +  setupPyBuildFlags = [ "--inplace" ];

I'm not sure how to run the tests after installation of the binary wheel. I thought that was the default behavior in nixpkgs (`doInstallCheck` behaves this way IIUC and is how the Python infrastructure runs tests), but it seems like tests are run against the source, which without `--inplace` will not have the appropriate SOs in place to do anything.
