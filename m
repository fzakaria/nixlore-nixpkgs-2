From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.servefile: init at 0.5.3
Date: Wed, 01 Dec 2021 21:32:30 +0000
Message-ID: <147307.rc760586569@nixpkgs.nixlore.dev>
In-Reply-To: <147307.rc759819999@nixpkgs.nixlore.dev>
References: <147307@nixpkgs.nixlore.dev> <147307.rc759819999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147307#discussion_r760586569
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

what platform are you running on? is sandboxing enabled? I'm not seeing these errors but they look like similar to the ones pointed out in https://github.com/NixOS/nixpkgs/pull/147307#issuecomment-981094807.
