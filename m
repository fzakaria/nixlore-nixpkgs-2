From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynvml: Add patch for finding libnvidia-ml.so.1 on NixOS
Date: Mon, 30 Jan 2023 21:20:11 +0000
Message-ID: <209505.rc1091169829@nixpkgs.nixlore.dev>
In-Reply-To: <209505.rc1084669137@nixpkgs.nixlore.dev>
References: <209505@nixpkgs.nixlore.dev> <209505.rc1084669137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209505#discussion_r1091169829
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
> ++                            nvmlLib = CDLL("@driverLink@/lib/libnvidia-ml.so.1")

Checking the relative library before falling back on the absolute nix derivation allows for overrides through `LD_LIBRARY_PATH`.

See https://github.com/NixOS/nixpkgs/issues/189217#issuecomment-1238292434
