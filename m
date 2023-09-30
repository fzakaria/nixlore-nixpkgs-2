From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aioprometheus: init at unstable-2023-03-14
Date: Sat, 30 Sep 2023 16:29:32 +0000
Message-ID: <258023.rc1341984706@nixpkgs.nixlore.dev>
In-Reply-To: <258023.rc1341452657@nixpkgs.nixlore.dev>
References: <258023@nixpkgs.nixlore.dev> <258023.rc1341452657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258023#discussion_r1341984706
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioprometheus/default.nix b/pkgs/development/python-modules/aioprometheus/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  pytestFlagsArray = [
> +    # AttributeError: 'NoneType' object has no attribute 'app'
> +    "--deselect=tests/test_fastapi.py::TestFastAPIUsage::test_asgi_middleware"
> +
> +    # AssertionError: no logs of level ERROR or higher triggered on quart.app
> +    "--deselect=tests/test_quart.py::TestQuartRender::test_asgi_middleware"
> +    "--deselect=tests/test_quart.py::TestQuartRender::test_asgi_middleware_group_status_codes_enabled"
> +  ];

We do not need it now as test are no more failing
