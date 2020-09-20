From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mock-open: 1.3.1 -> 1.4.0
Date: Sun, 20 Sep 2020 13:49:48 +0000
Message-ID: <98313.rc491693479@nixpkgs.nixlore.dev>
In-Reply-To: <98313.rc491672883@nixpkgs.nixlore.dev>
References: <98313@nixpkgs.nixlore.dev> <98313.rc491672883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98313#discussion_r491693479
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mock-open/default.nix b/pkgs/development/python-modules/mock-open/default.nix
> @@ -1,17 +1,25 @@
> [...]
> +    (fetchpatch {
> +      name = "ascii-only.patch";
> +      url = "https://github.com/das-g/mock-open/commit/521ff260da127949fe4aceff1667cba223c5b07b.patch";
> +      sha256 = "0ampbhk7kwkn0q5d2h9wrflkr8fji2bybmdck4qdzw1qkslfwwrn";
> +    })
> +  ];
> +
>    propagatedBuildInputs = lib.optional (pythonOlder "3.3") mock;

If someone's done the work to find out that the actual supported range of versions is, I'd just leave it. Could always have someone trying to use their own custom-built 3.2 they're trying to test something historical against.
