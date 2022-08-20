From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coinmetrics-api-client: init at 2022.8.29.6
Date: Sat, 20 Aug 2022 07:17:50 +0000
Message-ID: <187521.rc950661675@nixpkgs.nixlore.dev>
In-Reply-To: <187521.patch.ef49a84500e0@nixpkgs.nixlore.dev>
References: <187521@nixpkgs.nixlore.dev> <187521.patch.ef49a84500e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187521#discussion_r950661675
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coinmetrics-api-client/default.nix b/pkgs/development/python-modules/coinmetrics-api-client/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-Gg6UVWaLrd/TrGVhVmUgH50nguqFa9qWXwNbGj2nmbI=";
> +  };
> +
> +  nativeBuildInputs = [ poetry ];

The package should use `poetry-core` if possible.

Fetch this patch: https://github.com/coinmetrics/api-client-python/pull/7/commits/2d79bb1272a0f28a136f5de8bdbfa6e090c37b30
