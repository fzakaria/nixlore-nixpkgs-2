From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynvml: Add patch for finding libnvidia-ml.so.1 on NixOS
Date: Sat, 07 Jan 2023 16:53:58 +0000
Message-ID: <209505.rc1064024256@nixpkgs.nixlore.dev>
In-Reply-To: <209505.rc1064019186@nixpkgs.nixlore.dev>
References: <209505@nixpkgs.nixlore.dev> <209505.rc1064019186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209505#discussion_r1064024256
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

You'll also need to replace `/run/opengl-driver/lib` with `@driverLink@/lib` for the substitution to work
