From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyTorch: Reduce closure size by ~500MB
Date: Thu, 11 Nov 2021 13:55:21 +0000
Message-ID: <144814.rc747518867@nixpkgs.nixlore.dev>
In-Reply-To: <144814.rc746162300@nixpkgs.nixlore.dev>
References: <144814@nixpkgs.nixlore.dev> <144814.rc746162300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144814#discussion_r747518867
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -25,7 +25,7 @@
>    ninja,
>  
>    # dependencies for torch.utils.tensorboard
> -  pillow, six, future, tensorflow-tensorboard, protobuf,
> +  tensorboardSupport ? true, pillow, six, future, tensorflow-tensorboard, protobuf,

I don't think adding a `tensorboardSupport` option is a good idea. Since, even if you disable this, PyTorch will still contain the bits that need TensorBoard. Plus it creates more options that are probably not well-tested.

Upstream PyTorch doesn't require TensorBoard. There is a PyTorch utility module that requires TensorBoard, but I think it's more intended for lazy loading (if you have TensorBoard installed, you can load the module).

I think if we want to be comprehensive about dependencies, we should always depend on TensorBoard. Or if we believe this is optional 'lazy loading' functionality (like upstream), we should completely remove these dependencies.
