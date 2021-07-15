From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow: Fix numpy==1.20 support
Date: Thu, 15 Jul 2021 01:32:27 +0000
Message-ID: <130022.rc670060287@nixpkgs.nixlore.dev>
In-Reply-To: <130022.rc668450893@nixpkgs.nixlore.dev>
References: <130022@nixpkgs.nixlore.dev> <130022.rc668450893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130022#discussion_r670060287
X-GitHub-Login: bergkvist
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

I agree that this fix feels like it belongs in the Tensorflow repository. (or perhaps even as a change/fix to np.prod in the Numpy repository)

There have been open PRs to resolve the issue upstream/in the Tensorflow repo for more than 2 months. Supporting Numpy 1.20 doesn't seem to be a high priority for the Tensorflow team - since Numpy 1.19 is working fine with Tensorflow.

Numpy 1.20-support is pretty much essential in order for Tensorflow to work within the nixpkgs ecosystem, since nixpkgs currently ships NumPy 1.20 (pkgs.python3.pkgs.numpy). Downgrading NumPy to 1.19 in nixpkgs also seems like a risky option - since it might break something else depending on 1.20 or higher.

Shipping multiple versions of the same Python library within nixpkgs is also not a good option - since any environment that depends on multiple versions of the same python-library will break. That said, there is some interesting discussion around how to make it work here: https://discourse.nixos.org/t/allowing-multiple-versions-of-python-package-in-pythonpath-nixpkgs/3849
