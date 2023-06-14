From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.genson: init at 1.2.2
Date: Wed, 14 Jun 2023 16:47:33 +0000
Message-ID: <237775.rc1229909048@nixpkgs.nixlore.dev>
In-Reply-To: <237775.patch.089dcf9e302e@nixpkgs.nixlore.dev>
References: <237775@nixpkgs.nixlore.dev> <237775.patch.089dcf9e302e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237775#discussion_r1229909048
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-3RaGY/F//Zt3aOH5ZO+jvRc6vn0+yT14MTYg6yCzO3w=";
> +  };
> +
> +  patches = [ ./fix-test-bin.patch ];
> +
> +  propagatedBuildInputs = [ jsonschema ];
> +

Since `python setup.py test` has been deprecated, it would be better to use `unittestCheckHook`.

see, https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages
