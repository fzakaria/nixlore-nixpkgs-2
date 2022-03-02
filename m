From: "simeoncarstens" <simeoncarstens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python39Packages.pymc3: fix
Date: Wed, 02 Mar 2022 18:50:54 +0000
Message-ID: <161947.rc818000135@nixpkgs.nixlore.dev>
In-Reply-To: <161947.patch.dd24ce20a29e@nixpkgs.nixlore.dev>
References: <161947@nixpkgs.nixlore.dev> <161947.patch.dd24ce20a29e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161947#discussion_r818000135
X-GitHub-Login: simeoncarstens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/theano-pymc/default.nix b/pkgs/development/python-modules/theano-pymc/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    filelock
> +  ];
> +
> +  checkInputs = [
> +    pytest
> +    nose
> +    parameterized
> +  ];

If you don't run the test suite, you likely won't need the `checkInputs` either, I guess. But maybe there is a point in keeping them in order to run a part of the tests manually. I don't know what the recommendation here is.
