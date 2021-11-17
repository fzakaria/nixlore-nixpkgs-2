From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyTorch: Reduce closure size by ~500MB
Date: Wed, 17 Nov 2021 01:14:14 +0000
Message-ID: <144814.rc750808376@nixpkgs.nixlore.dev>
In-Reply-To: <144814.rc746162300@nixpkgs.nixlore.dev>
References: <144814@nixpkgs.nixlore.dev> <144814.rc746162300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144814#discussion_r750808376
X-GitHub-Login: kevinmehall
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

I removed the commit adding the `tensorboardSupport` option. I will open another PR for that, either splitting the `torch.utils.tensorboard` module into its own package if I can figure out how to do that, or else removing those dependencies.
