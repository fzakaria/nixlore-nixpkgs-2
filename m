From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: init at 0.11.2 & nixos/weylus: init
Date: Sun, 22 Aug 2021 18:20:24 +0000
Message-ID: <135284.rc693538333@nixpkgs.nixlore.dev>
In-Reply-To: <135284.rc693526090@nixpkgs.nixlore.dev>
References: <135284@nixpkgs.nixlore.dev> <135284.rc693526090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135284#discussion_r693538333
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "weylus";
> +  version = "0.11.2";
> +
> +  src = fetchzip {
> +    url = "https://github.com/H-M-H/Weylus/releases/download/v${version}/linux.zip";

It's explained in the PR description:

> It's not a binary source package due to the build process being very complex, having to compile ffmpeg and headers for graphics from source separately. I tried packaging it source based but it ended up looking something like this, and even this failed to build for no reason that I could understand: https://github.com/legendofmiracles/nixpkgs/commit/3689ae97319418fd56aba0f16677f5fcf27ae27b

It needs typescript, C++, C and uses different build flags for ffmpeg, x264, nv-headers and libva, it expects to compile them itself.

I also had to do a lot of patching.

In short, it's way to complex and would only waste time on hydra.
