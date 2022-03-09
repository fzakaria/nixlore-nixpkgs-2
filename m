From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Wed, 09 Mar 2022 13:50:35 +0000
Message-ID: <162624.rc822667367@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.6959e91eb6b1@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.6959e91eb6b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r822667367
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/social-auth-core/default.nix b/pkgs/development/python-modules/social-auth-core/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    python3-saml
> +  ];
> +
> +  checkInputs = [
> +    pytest
> +    httpretty
> +    pytest-cov
> +  ];

use `pytestCheckHook` instead and get rid of coverage by removing the `--cov=` argument here https://github.com/python-social-auth/social-core/blob/master/tox.ini#L15.
