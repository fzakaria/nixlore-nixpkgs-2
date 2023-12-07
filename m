From: "onthestairs" <onthestairs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttoolbox: init at 3.7.1
Date: Thu, 07 Dec 2023 12:05:35 +0000
Message-ID: <203480.rc1418863077@nixpkgs.nixlore.dev>
In-Reply-To: <203480.rc1418456633@nixpkgs.nixlore.dev>
References: <203480@nixpkgs.nixlore.dev> <203480.rc1418456633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203480#discussion_r1418863077
X-GitHub-Login: onthestairs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lttoolbox/default.nix b/pkgs/applications/misc/lttoolbox/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +  configurePhase = ''
> +    ./autogen.sh --prefix $out
> +  '';
> +  doCheck = true;
> +  checkPhase = ''
> +    ${pkgs.python3}/bin/python3 tests/run_tests.py
> +  '';

I couldn't get it to work with the pytest hook, I think because it does some magic setup in [`run_tests.py`](https://github.com/apertium/lttoolbox/blob/v3.7.1/tests/run_tests.py).
