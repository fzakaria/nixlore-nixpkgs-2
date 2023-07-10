From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rauth: init at 0.7.2
Date: Mon, 10 Jul 2023 01:46:59 +0000
Message-ID: <242558.rc1257630910@nixpkgs.nixlore.dev>
In-Reply-To: <242558.rc1257604895@nixpkgs.nixlore.dev>
References: <242558@nixpkgs.nixlore.dev> <242558.rc1257604895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242558#discussion_r1257630910
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rauth/default.nix b/pkgs/development/python-modules/rauth/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    requests
> +  ];
> +
> +  nativeCheckInputs = [
> +    flake8
> +  ];

In such cases, we can use something like `fetchFromGitHub` to fetch the source directly from the VCS.
However, since this package is related to networking, it may not pass most tests.
