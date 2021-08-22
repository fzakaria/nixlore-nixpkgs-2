From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-lsp-server: make some dependencies optional
Date: Sun, 22 Aug 2021 14:17:18 +0000
Message-ID: <135276.rc693509042@nixpkgs.nixlore.dev>
In-Reply-To: <135276.rc693507531@nixpkgs.nixlore.dev>
References: <135276@nixpkgs.nixlore.dev> <135276.rc693507531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135276#discussion_r693509042
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lsp-server/default.nix b/pkgs/development/python-modules/python-lsp-server/default.nix
> @@ -22,8 +22,21 @@
> [...]
> +, withFlake8 ? true
> +, withMccabe ? true
> +, withPycodestyle ? true
> +, withPydocstyle ? true
> +, withPyflakes ? true
> +, withPylint ? true
> +, withRope ? true
> +, withYapf ? true

[python-lsp-black](https://github.com/python-lsp/python-lsp-black#usage) recommends users to not have `autopep8` and `yapf` installed, there could be other plugins that doesn't work well with the some of these dependencies. The optional dependencies might also add extra lint messages that users might dislike (I don't care about my scripts' complexity, but mccabe is included by default and there is not easy way of removing it).
