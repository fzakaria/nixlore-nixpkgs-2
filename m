From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.servefile: init at 0.5.3
Date: Sat, 09 Apr 2022 22:42:32 +0000
Message-ID: <147307.rc846687846@nixpkgs.nixlore.dev>
In-Reply-To: <147307.rc759819999@nixpkgs.nixlore.dev>
References: <147307@nixpkgs.nixlore.dev> <147307.rc759819999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147307#discussion_r846687846
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/servefile/default.nix b/pkgs/development/python-modules/servefile/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ pyopenssl ];
> +
> +  checkInputs = [ pytestCheckHook requests ];
> +  # Test attempts to connect to a port on localhost which fails in nix build
> +  # environment.
> +  disabledTests = [ "test_abort_download" ];

Ok, just pushed https://github.com/NixOS/nixpkgs/commit/9ec60f810df8c4b6e0851e00f4a4d86be3340e69 which should resolve the test failures.
