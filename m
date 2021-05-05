From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flametree: enable tests
Date: Wed, 05 May 2021 20:33:09 +0000
Message-ID: <121736.rc626878170@nixpkgs.nixlore.dev>
In-Reply-To: <121736.rc626122749@nixpkgs.nixlore.dev>
References: <121736@nixpkgs.nixlore.dev> <121736.rc626122749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121736#discussion_r626878170
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flametree/default.nix b/pkgs/development/python-modules/flametree/default.nix
> @@ -1,25 +1,40 @@
> [...]
> +    pytestCheckHook
> +    weasyprint
> +  ];
> +
> +  disabledTests = [
> +    # Fontconfig is needed for weasyprint test
> +    "test_weasyprint"
> +  ];

How about setting `preCheck` anyway and maybe leaving that file size assertion to fix in the future?
