From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Fri, 12 Jan 2024 11:33:53 +0000
Message-ID: <260745.rc1450284595@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1449208545@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1449208545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1450284595
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -19,10 +19,17 @@
>  , gtest
>  , protobuf3_21
>  , pythonSupport ? true
> +, cudaSupport
> +, cudaPackages
> +, cudaCapabilities ? cudaPackages.cudaFlags.cudaCapabilities

I don't belong here, but I have wondered about similar things before: if `cudaPackages` is provided a value from `callPackage`, is there a way to make it take precedence over `cudaCapabilities` (and re-assign `cudaCapabilities` to use the replaced input)? Or in other words, is there a way to make this conditional if the package has been overridden, and detect if `cudaPackages` is no longer default?

That question is a curiosity, but I do have some feedback. Please document this to tell the user that if overridden, `cudaCapabilities` needs to be overlain *after* the `cudaPackages` override.

I would trip on this.
