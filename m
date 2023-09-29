From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aioprometheus: init at unstable-2023-03-14
Date: Fri, 29 Sep 2023 14:42:07 +0000
Message-ID: <258023.rc1341452657@nixpkgs.nixlore.dev>
In-Reply-To: <258023.patch.4216f2bf0648@nixpkgs.nixlore.dev>
References: <258023@nixpkgs.nixlore.dev> <258023.patch.4216f2bf0648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258023#discussion_r1341452657
X-GitHub-Login: fabaff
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

The deselected tests should handled with `disabledTests`.
