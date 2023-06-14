From: "fwc" <fwc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] enochecker-test: init at 0.9.0
Date: Wed, 14 Jun 2023 17:02:11 +0000
Message-ID: <237770.rc1229924686@nixpkgs.nixlore.dev>
In-Reply-To: <237770.rc1229876073@nixpkgs.nixlore.dev>
References: <237770@nixpkgs.nixlore.dev> <237770.rc1229876073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237770#discussion_r1229924686
X-GitHub-Login: fwc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/enochecker_test/default.nix b/pkgs/development/python-modules/enochecker_test/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    pytest
> +    requests
> +    tomli
> +    typish
> +    urllib3
> +  ];
> +
> +  doCheck = false;

> Why disable the tests?

Testing fails with the following [log](https://github.com/NixOS/nixpkgs/files/11748713/enochecker_test-tests.log). As far as I understand, not the test itself fails but during test setup, the test runner / setuptools tries to download the `requirements.txt` packages.

I do not know how to debug/fix this (pointers much appreciated), thus I disabled them for now.
