From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyTorch: Reduce closure size by ~500MB
Date: Fri, 12 Nov 2021 00:23:28 +0000
Message-ID: <144814.rc747899693@nixpkgs.nixlore.dev>
In-Reply-To: <144814.rc746162300@nixpkgs.nixlore.dev>
References: <144814@nixpkgs.nixlore.dev> <144814.rc746162300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144814#discussion_r747899693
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

Is there a better place for these kind of dependencies than `propagatedBuildInputs`? One issue with this `tensorboardSupport` option is that changing it forces a full rebuild even though nothing actually changes in this derivation -- it is only a runtime dependency of a specific submodule. In Debian terms, this would be a "Suggests" dependency (though the actual Debian `pytorch` package doesn't have tensorboard as a dependency at all). It would be ideal to have some way to not have these dependencies when they are not needed, like our case of building a minimal Docker image.

Anyway, would you prefer if I removed the "Make tensorboard dependencies optional" commit from this PR?
