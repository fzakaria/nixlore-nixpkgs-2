From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynvml: Add patch for finding libnvidia-ml.so.1 on NixOS
Date: Sat, 07 Jan 2023 16:00:05 +0000
Message-ID: <209505.rc1064019186@nixpkgs.nixlore.dev>
In-Reply-To: <209505.patch.7650f5f86f20@nixpkgs.nixlore.dev>
References: <209505@nixpkgs.nixlore.dev> <209505.patch.7650f5f86f20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209505#discussion_r1064019186
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynvml/0001-locate-libnvidia-ml.so.1-on-NixOS.patch b/pkgs/development/python-modules/pynvml/0001-locate-libnvidia-ml.so.1-on-NixOS.patch
> @@ -0,0 +1,17 @@
> [...]
> +                     else:
> +                         # assume linux
> +-                        nvmlLib = CDLL("libnvidia-ml.so.1")
> ++                        try:
> ++                            nvmlLib = CDLL("libnvidia-ml.so.1")
> ++                        except OSError:
> ++                            # assume NixOS
> ++                            nvmlLib = CDLL("/run/opengl-driver/lib/libnvidia-ml.so.1")

This should probably derive from `addOpenGLRunpath.driverLink` rather than hardcoding the path.

Take a look at https://github.com/NixOS/nixpkgs/pull/190023/files#diff-efbc04aeb62d14c6562bd57d0c8f4730a392178d3c1171ffea3731d0f194c2e4R112-R119 for an example of patch templating
