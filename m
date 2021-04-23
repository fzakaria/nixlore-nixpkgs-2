From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dyndnsc: 0.5.1 -> 0.6.1
Date: Fri, 23 Apr 2021 21:18:53 +0000
Message-ID: <120447.rc619500962@nixpkgs.nixlore.dev>
In-Reply-To: <120447.patch.932ec5518e85@nixpkgs.nixlore.dev>
References: <120447@nixpkgs.nixlore.dev> <120447.patch.932ec5518e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120447#discussion_r619500962
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-console-scripts/default.nix b/pkgs/development/python-modules/pytest-console-scripts/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      sha256 = "sha256-EcKucRSQpWbYw6oV4cFOYMCiOaYAGyAq8lfS89R06g8=";
> +    })
> +  ];
> +  postPatch = ''
> +    # TODO: should we upstream this one?
> +    substituteInPlace pytest_console_scripts.py --replace "['python']" "[sys.executable]"
> +
> +    substituteInPlace tests/test_run_scripts.py --replace "#!/usr/bin/env python" "#!${python.interpreter}"

Use `patchShebangs`.
