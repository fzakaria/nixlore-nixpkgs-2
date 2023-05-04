From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rouge-score: init at 0.1.2
Date: Thu, 04 May 2023 16:39:11 +0000
Message-ID: <229208.rc1185258697@nixpkgs.nixlore.dev>
In-Reply-To: <229208.patch.ed70c1547b2f@nixpkgs.nixlore.dev>
References: <229208@nixpkgs.nixlore.dev> <229208.patch.ed70c1547b2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229208#discussion_r1185258697
X-GitHub-Login: SuperSandro2000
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

Can we avoid this by fetching from github?
