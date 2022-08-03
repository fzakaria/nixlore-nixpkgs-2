From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdm: 1.14.0 -> 2.1.2
Date: Wed, 03 Aug 2022 08:27:26 +0000
Message-ID: <182981.rc936382889@nixpkgs.nixlore.dev>
In-Reply-To: <182981.patch.355a150e8aa3@nixpkgs.nixlore.dev>
References: <182981@nixpkgs.nixlore.dev> <182981.patch.355a150e8aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182981#discussion_r936382889
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unearth/default.nix b/pkgs/development/python-modules/unearth/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    packaging
> +    requests
> +  ] ++ lib.optionals (pythonOlder "3.8") [
> +    cached-property
> +  ];
> +

Needs to either disable `doCheck` or configure explicit `checkInputs` (like `pytestCheckHook`) or an explicit `checkPhase` for running tests.
