From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Sat, 15 Jul 2023 23:55:25 +0000
Message-ID: <243459.rc1264585484@nixpkgs.nixlore.dev>
In-Reply-To: <243459.patch.fd18043cc185@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev> <243459.patch.fd18043cc185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1264585484
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/irrd/default.nix b/pkgs/servers/misc/irrd/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +    export IRRD_REDIS_URL="redis://localhost/1"
> +  '';
> +
> +  # skip tests that require internet access
> +  pytestFlagsArray = [
> +    "--deselect=irrd/scripts/tests/test_irr_rpsl_submit.py::Test900Command::test_020_dash_o_noop"
> +    "--deselect=irrd/scripts/tests/test_irr_rpsl_submit.py::Test900Command::test_050_non_json_response"
> +  ];

If the test names are unique, using `disabledTests` can simplify this a lot.
