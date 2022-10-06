From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-arango: init at 7.5.1
Date: Thu, 06 Oct 2022 15:54:57 +0000
Message-ID: <193783.rc989223841@nixpkgs.nixlore.dev>
In-Reply-To: <193783.rc985017172@nixpkgs.nixlore.dev>
References: <193783@nixpkgs.nixlore.dev> <193783.rc985017172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193783#discussion_r989223841
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-arango/default.nix b/pkgs/development/python-modules/python-arango/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  pythonImportsCheck = [ "arango" ];
> +
> +  nativeBuildInputs = [
> +    mock
> +    pytest
> +  ];

For reference: I disabled 27 disabled tests of ~150 total. So this is still likely reasonable, but I am still a bit suspicious. Should I investigate further? `python-arango` [7.5.1](https://github.com/ArangoDB-Community/python-arango/releases/tag/7.5.1) seems to have corrected for many changes from `arangodb` 3.10.0. My gut feeling is that the test failures are mostly quirks to do with running in the sandbox.
