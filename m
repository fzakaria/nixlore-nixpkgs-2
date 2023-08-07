From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywb: Init at 2.7.4
Date: Mon, 07 Aug 2023 23:24:29 +0000
Message-ID: <189950.rc1286459291@nixpkgs.nixlore.dev>
In-Reply-To: <189950.patch.74047d4fd916@nixpkgs.nixlore.dev>
References: <189950@nixpkgs.nixlore.dev> <189950.patch.74047d4fd916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189950#discussion_r1286459291
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pywb/default.nix b/pkgs/tools/misc/pywb/default.nix
> @@ -0,0 +1,207 @@
> [...]
> +  ];
> +
> +  testExpression = optionalString (disabledTests != [])
> +    "-k 'not ${concatStringsSep " and not " disabledTests}'";
> +
> +  checkPhase = ''
> +    py.test tests/ ${testExpression}
> +  '';

Please use [pytestCheckHook](https://nixos.org/manual/nixpkgs/stable/#using-pytestcheckhook)
