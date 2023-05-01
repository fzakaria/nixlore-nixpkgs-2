From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rouge-score: init at 0.1.2
Date: Mon, 01 May 2023 03:29:45 +0000
Message-ID: <229208.rc1181370576@nixpkgs.nixlore.dev>
In-Reply-To: <229208.patch.ed70c1547b2f@nixpkgs.nixlore.dev>
References: <229208@nixpkgs.nixlore.dev> <229208.patch.ed70c1547b2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229208#discussion_r1181370576
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rouge-score/default.nix b/pkgs/development/python-modules/rouge-score/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    pushd "$out"
> +    ${python.interpreter} lib/python3.10/site-packages/rouge_score/test_util.py

This `test_util.py` and the one in lines 34-35 are different.
Therefore, the test does not work correctly.
