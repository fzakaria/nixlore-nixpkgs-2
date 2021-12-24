From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.jaxlib: refactor to support Nix-based builds
Date: Fri, 24 Dec 2021 13:07:07 +0000
Message-ID: <151909.rc775009729@nixpkgs.nixlore.dev>
In-Reply-To: <151909.rc774890270@nixpkgs.nixlore.dev>
References: <151909@nixpkgs.nixlore.dev> <151909.rc774890270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151909#discussion_r775009729
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -1,90 +1,280 @@
> [...]
> +      build:cuda --action_env TF_CUDA_COMPUTE_CAPABILITIES="${lib.concatStringsSep "," cudaCapabilities}"
> +    '' + ''
> +      CFG
> +    '';
> +
> +    # Copy-paste from TF derivation.
> +    # Most of these are not really used in jaxlib compilation but it's simpler to keep it
> +    # 'as is' so that it's more compatible with TF derivation.

There are several issues with modifying this list:
* I'm not aware of any easy way of determining which packages exactly are needed for `jaxlib` ouf of this list. One could try to either manually analyse all transitive dependencies from `build/BUILD.bazel` and match them to the `TF_SYSTEM_LIBS` list or write and maintain a (non-trivial) automated script to do so. Just "commenting out one by one and try" approach won't work as the dependencies will be just replaced by Bazel-provided ones.
* Even if the above step is done - this list changes regularly and, therefore, needs to be maintained. Copy-pasting it from `tensorflow` build is much easier than re-doing this analysis on each change.
* The case of missing dependencies on Nix side (= if this list claims some deps are provided by system but are actually missing in Nix build environment) is easy to spot: the build will fail (and typically quite early). The opposite case (if the list is too short / doesn't include some of the possible dependencies) is a 'silent failure': the build will succeed, it's just that Bazel will inject its own provided dependencies. Hence, I'd prefer to keep this list as comprehensive as possible to bump into the build failures instead of silent pulls of deps by Bazel.
