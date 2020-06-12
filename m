From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.iterm2: init at 1.14
Date: Fri, 12 Jun 2020 17:01:33 +0000
Message-ID: <90199.rc439538746@nixpkgs.nixlore.dev>
In-Reply-To: <90199.patch.cf0cf953e743@nixpkgs.nixlore.dev>
References: <90199@nixpkgs.nixlore.dev> <90199.patch.cf0cf953e743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90199#discussion_r439538746
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iterm2/default.nix b/pkgs/development/python-modules/iterm2/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  propagatedBuildInputs = [ protobuf websockets ];
> +
> +  # The tests require pyobjc. We can't use pyobjc because at
> +  # time of writing the pyobjc derivation is disabled on python 3.
> +  # iterm2 won't build on python 2 because it depends on websockets
> +  # which is disabled below python 3.3.
> +  doCheck = false;

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.
