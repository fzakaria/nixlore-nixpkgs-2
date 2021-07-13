From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow: Fix numpy==1.20 support
Date: Tue, 13 Jul 2021 06:01:47 +0000
Message-ID: <130022.rc668450893@nixpkgs.nixlore.dev>
In-Reply-To: <130022.patch.fe76d162e2ab@nixpkgs.nixlore.dev>
References: <130022@nixpkgs.nixlore.dev> <130022.patch.fe76d162e2ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130022#discussion_r668450893
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/support-numpy-1.20.patch b/pkgs/development/python-modules/tensorflow/support-numpy-1.20.patch
> @@ -0,0 +1,21 @@
> [...]
> + from tensorflow.python.ops.gen_array_ops import *
> +@@ -2897,7 +2898,7 @@ def matrix_set_diag(
> +
> + def _constant_if_small(value, shape, dtype, name):
> +   try:
> +-    if np.prod(shape) < 1000:
> ++    if math_ops.reduce_prod(shape) < 1000:
> +       return constant(value, shape=shape, dtype=dtype, name=name)

I feel like this should probably be upstreamed, there's nothing nixpkgs specific in it.
