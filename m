From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rouge-score: init at 0.1.2
Date: Thu, 04 May 2023 20:11:33 +0000
Message-ID: <229208.rc1185468443@nixpkgs.nixlore.dev>
In-Reply-To: <229208.rc1185258697@nixpkgs.nixlore.dev>
References: <229208@nixpkgs.nixlore.dev> <229208.rc1185258697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229208#discussion_r1185468443
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rouge-score/default.nix b/pkgs/development/python-modules/rouge-score/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    hash = "sha256-x9TaJoPmjJq/ATXvkV1jpGZDZm+EjlWKG59+rRf/DwQ=";
> +  };
> +
> +  # the tar file from pypi doesn't come with the test data
> +  postPatch = ''
> +    substituteInPlace rouge_score/test_util.py \
> +      --replace 'os.path.join(os.path.dirname(__file__), "testdata")' '"${testdata}/rouge/testdata/"'
> +  '';

Only if we disable nearly all the checks. The test data doesn't come with the tarball from pypi. The test data isn't very large, fortunately.
