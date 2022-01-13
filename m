From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Thu, 13 Jan 2022 14:14:13 +0000
Message-ID: <153896.rc783995177@nixpkgs.nixlore.dev>
In-Reply-To: <153896.rc783938401@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.rc783938401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r783995177
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boxx/default.nix b/pkgs/development/python-modules/boxx/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  checkInputs = [
> +    xvfb-run
> +    pytorch
> +    torchvision
> +  ];
> +
> +  checkPhase = ''
> +    xvfb-run python -m unittest

It seems that in this case doesn't matter

boxx depends indirectly on protobuf and it's not supported on pypy for example

If in the future that library works again on pypy it's less things to change and less things to break
