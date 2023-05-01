From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rouge-score: init at 0.1.2
Date: Mon, 01 May 2023 03:13:28 +0000
Message-ID: <229208.rc1181367358@nixpkgs.nixlore.dev>
In-Reply-To: <229208.patch.ed70c1547b2f@nixpkgs.nixlore.dev>
References: <229208@nixpkgs.nixlore.dev> <229208.patch.ed70c1547b2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229208#discussion_r1181367358
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rouge-score/default.nix b/pkgs/development/python-modules/rouge-score/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    cp ${testdata}/rouge/test_util.py .
> +    substituteInPlace test_util.py \
> +      --replace 'os.path.join(os.path.dirname(__file__), "testdata")' '${testdata}/rouge/testdata'
> +  '';
> +
> +  nativeBuildInputs = [ absl-py nltk numpy six ];
> +
> +  enableParallelBuilding = true;

```suggestion
```
There is no need to build in parallel.
