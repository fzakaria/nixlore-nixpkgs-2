From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pycardano: init at 0.9.0
Date: Thu, 31 Aug 2023 08:25:12 +0000
Message-ID: <252483.rc1311276778@nixpkgs.nixlore.dev>
In-Reply-To: <252483.patch.4810bb105ebb@nixpkgs.nixlore.dev>
References: <252483@nixpkgs.nixlore.dev> <252483.patch.4810bb105ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252483#discussion_r1311276778
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycardano/default.nix b/pkgs/development/python-modules/pycardano/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  cose_0_9_dev8 = cose.overridePythonAttrs (old: rec {
> +    version = "0.9.dev8";
> +    src = (old.src.override {
> +      rev = "v${version}";
> +      hash = "sha256-/jwq2C2nvHInsgPG4jZCr+XsvlUJdYewAkasrUPVaHM=";
> +    });
> +    pythonImportsCheck = [ "cose" ];
> +  });

Overriding for Python modules should be avoided by all costs and only used as a last resort. If the pinning `pycardano` for `cose` can't be relaxed then upstream has to fix it.
