From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyTorch: Reduce closure size by ~500MB
Date: Fri, 12 Nov 2021 08:43:21 +0000
Message-ID: <144814.rc748070232@nixpkgs.nixlore.dev>
In-Reply-To: <144814.rc746162300@nixpkgs.nixlore.dev>
References: <144814@nixpkgs.nixlore.dev> <144814.rc746162300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144814#discussion_r748070232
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

I think we should seriously consider removing the Tensorboard dependency altogether. It is not necessary for normal PyTorch usage. I also know a lot of PyTorch users that use different means of tracking experiments (e.g. Weights & Biases). Like you say, it's really annoying to have this in your closure when you want to e.g. make Docker images.

Another thing we could consider (I haven't looked at how feasible this is) is removing the tensorboard submodule altogether and moving it to a separate package (`pytorch-tensorboard`). But we'd have to check whether this is possible while retaining the same import paths, etc.

I guess to expedite this PR it would be best to drop the commit for now and then make a separate PR later that either removes the Tensorboard dependency or takes the split package approach.
