From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Fri, 09 Apr 2021 03:18:43 +0000
Message-ID: <117591.rc610316375@nixpkgs.nixlore.dev>
In-Reply-To: <117591.patch.1e1d29c2af64@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.patch.1e1d29c2af64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r610316375
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bionic-prebuilt/default.nix b/pkgs/os-specific/linux/bionic-prebuilt/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  ndk_support_headers = fetchzip {
> +    url ="https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/refs/heads/ndk-release-r23/clang-r383902b/include/c++/v1/support.tar.gz";
> +    sha256 = "0314caslxh6ngx4mf28f5vcfk332z7ds2szx6w4wr7p3s3f4xlv4";
> +    stripRoot = false;
> +  };
> +
> +  kernelHeaders = pkgs.makeLinuxHeaders {
> +    arch = "arm64";

`linuxArch` would be `arm64` anyways, so why do you need this to be a parameter?
