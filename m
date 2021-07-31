From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sage: 9.3 -> 9.4
Date: Sat, 31 Jul 2021 01:49:00 +0000
Message-ID: <130396.rc680288176@nixpkgs.nixlore.dev>
In-Reply-To: <130396.rc676099329@nixpkgs.nixlore.dev>
References: <130396@nixpkgs.nixlore.dev> <130396.rc676099329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130396#discussion_r680288176
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/memory_allocator/default.nix b/pkgs/development/python-modules/memory_allocator/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-UUcR71e3eAQIQpmWM+AVQxVtgHvrNjaIlHo5pURUln0=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    cython
> +  ];
> +

Thanks for the heads-up! I looked at this; this package has tests, and they are executed successfully when running `python setup.py test` (so the default `setuptoolsCheckPhase` runs the tests too). The tests are written in a way that  `pytest` (via `pytestCheckHook`) does not find anything to run. I'm open to suggestions, but I think leaving this implicit runs the most tests.
