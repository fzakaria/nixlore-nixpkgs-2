From: "jokatzke" <jokatzke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.trafilatura: init at 1.6.3
Date: Mon, 05 Feb 2024 15:20:11 +0000
Message-ID: <244656.rc1478422985@nixpkgs.nixlore.dev>
In-Reply-To: <244656.rc1478399665@nixpkgs.nixlore.dev>
References: <244656@nixpkgs.nixlore.dev> <244656.rc1478399665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244656#discussion_r1478422985
X-GitHub-Login: jokatzke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/courlan/default.nix b/pkgs/development/python-modules/courlan/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "test_urlcheck"
> +  ];
> +
> +  # nixify path to the courlan binary in the test suite
> +  postPatch = ''
> +    substituteInPlace tests/unit_tests.py \
> +      --replace '"courlan --help"' "'$out/bin/courlan --help'" \
> +      --replace 'courlan_bin = "courlan"' "courlan_bin = '$out/bin/courlan'"

Ah, you are right. I just didn't notice because the underlying test is able to access $out itself. Probably still better to fix though.
