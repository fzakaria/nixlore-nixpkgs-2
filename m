From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytest-spec: init at unstable-2023-06-04
Date: Sun, 01 Oct 2023 01:53:47 +0000
Message-ID: <258266.rc1342040413@nixpkgs.nixlore.dev>
In-Reply-To: <258266.patch.71affb0d731d@nixpkgs.nixlore.dev>
References: <258266@nixpkgs.nixlore.dev> <258266.patch.71affb0d731d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258266#discussion_r1342040413
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-spec/default.nix b/pkgs/development/python-modules/pytest-spec/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    hash = "sha256-dyDUdZJU4E4y1yCzunAX2c48Qv6ogu0b60U/5YbJvIU=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.cfg --replace "--flake8 " ""
> +    substituteInPlace pyproject.toml \
> +        --replace "poetry>=0.12" "poetry-core" \
> +        --replace "poetry.masonry.api" "poetry.core.masonry.api"

Please consider suggesting this change upstream.
