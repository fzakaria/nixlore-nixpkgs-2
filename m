From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow_2: 2.3.2 -> 2.4.0
Date: Sun, 10 Jan 2021 18:33:38 +0000
Message-ID: <108923.rc554605463@nixpkgs.nixlore.dev>
In-Reply-To: <108923.rc554594621@nixpkgs.nixlore.dev>
References: <108923@nixpkgs.nixlore.dev> <108923.rc554594621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108923#discussion_r554605463
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -277,16 +281,15 @@ let
> [...]
>  
>      removeRulesCC = false;
> +    # Without this Bazel complaints about sandbox violations.
> +    dontAddBazelOpts = true;
>  
>      fetchAttrs = {
> -      # So that checksums don't depend on these.
> -      TF_SYSTEM_LIBS = null;

> Why was this removed?

The way TensorFlow switches between the system and bundled dependencies is that at fetch time it either downloads the dependency and creates a repository out of it, or (if the dependency is listed in `TF_SYSTEM_LIBS`) creates the "proxy" repository that points to the system library using the files bundled with the "main" TensorFlow source code, see https://github.com/tensorflow/tensorflow/tree/master/third_party/systemlibs.

This means that if `TF_SYSTEM_LIBS` is not set at fetch time, the build won't use the system libraries, so having it set in any section outside of "fetch" is basically a no-op.

> I recall having issues trying to remove this in the past working on the ROCm TensorFlow derivation

Given the above, in the derivation currently present in Nixpkgs, the build doesn't actually use any of the system libraries, so the build that uses system libraries was likely never tested before and enabling them uncovered several issues - like incorrect dependencies or incompatibilities between the libraries bundled with TF and provided in Nixpkgs (see the comments for "protobuf" and "re2" in the changelist). It also could very well be that there are ROCm-specific issues on top of this, though.

> It might just be here to prevent changes to inputs into this derivation from changing these checksums.

Given that these "proxy" repositories that point to system libraries shouldn't encode any version-specific information (normally they just encode the library name to link to, e.g. see https://github.com/tensorflow/tensorflow/blob/master/third_party/systemlibs/jsoncpp.BUILD) - I don't expect that changing the inputs versions will change the checksum of the dependencies?
