From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Tue, 11 Jan 2022 12:35:09 +0000
Message-ID: <153896.rc782103472@nixpkgs.nixlore.dev>
In-Reply-To: <153896.rc781789216@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.rc781789216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r782103472
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyquaternion/default.nix b/pkgs/development/python-modules/pyquaternion/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-sfYa8hnLL+lmtft5oZISTy5jo/end6w8rfKVexqBvqg=";
> +  };
> +
> +  postPatch = ''
> +    echo "${version}" > VERSION.txt

It requires this file, it's present on the main repo but not on the pypi tarball

The repo as far as I remember doesn't tag its releases so you have the guesswork to discover what revision the version belongs so using the pypi tarball is preferable

For the nix usecase I think the author did a smart approach xD
