From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvtop: 2.0.4 -> 3.0.1
Date: Mon, 07 Nov 2022 12:54:27 +0000
Message-ID: <199894.rc1015387424@nixpkgs.nixlore.dev>
In-Reply-To: <199894.patch.22a77842fcb3@nixpkgs.nixlore.dev>
References: <199894@nixpkgs.nixlore.dev> <199894.patch.22a77842fcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199894#discussion_r1015387424
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/default.nix b/pkgs/tools/system/nvtop/default.nix
> @@ -1,67 +1,89 @@
> [...]
> +  ] else [
> +    "-DNVIDIA_SUPPORT=OFF"
> +  ])
> +  ++ (if drmSupport then [
> +    "-DLibdrm_INCLUDE_DIRS=${libdrm}/lib/stubs/libdrm.so.2"
> +  ] else [
> +    "-DAMDGPU_SUPPORT=OFF"
> +    "-DINTEL_SUPPORT=OFF"

If my understanding of [CmakeLists.txt](https://github.com/Syllo/nvtop/blob/master/src/CMakeLists.txt#L61) in source of the package is correct, libdrm is required for amd support only and we don't need to disable INTEL_SUPPORT in that case
