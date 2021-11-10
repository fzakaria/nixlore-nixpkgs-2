From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyTorch: Reduce closure size by ~500MB
Date: Wed, 10 Nov 2021 06:42:34 +0000
Message-ID: <144814.rc746286881@nixpkgs.nixlore.dev>
In-Reply-To: <144814.rc746162300@nixpkgs.nixlore.dev>
References: <144814@nixpkgs.nixlore.dev> <144814.rc746162300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144814#discussion_r746286881
X-GitHub-Login: jonringer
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

we should probably expose another `pytorchWithTensorboard` attr.

As long as it's the same underlying python package versions being exported, it should be okay if they get duplicated.
