From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus-bitcoin-exporter: init
Date: Mon, 05 Apr 2021 16:26:15 +0000
Message-ID: <89267.rc607183752@nixpkgs.nixlore.dev>
In-Reply-To: <89267.patch.596c486e53df@nixpkgs.nixlore.dev>
References: <89267@nixpkgs.nixlore.dev> <89267.patch.596c486e53df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89267#discussion_r607183752
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/riprova/default.nix b/pkgs/development/python-modules/riprova/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "04drdvjjbh370csv2vb5zamg2aanxqkfm6w361qkybnra4g4g0dz";
> +  };
> +
> +  propagatedBuildInputs = [ six ];
> +
> +  # PyPI archive doesn't have tests
> +  doCheck = false;
> +

We can at least do:

```
pythonImportsCheck = [ "riprova" ];
```
