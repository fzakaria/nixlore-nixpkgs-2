From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.splitRoot`: init
Date: Wed, 19 Jul 2023 15:43:11 +0000
Message-ID: <244358.rc1268269653@nixpkgs.nixlore.dev>
In-Reply-To: <244358.patch.b42e178ed4ba@nixpkgs.nixlore.dev>
References: <244358@nixpkgs.nixlore.dev> <244358.patch.b42e178ed4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244358#discussion_r1268269653
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/unit.nix b/lib/path/tests/unit.nix
> @@ -74,6 +74,19 @@ let
> [...]
> +      expr = splitRoot /.;
> +      expected = { root = /.; subpath = "./."; };
> +    };
> +    testSplitRootExample3 = {
> +      expr = splitRoot /foo/../bar;
> +      expected = { root = /.; subpath = "./bar"; };
> +    };
> +

Could you add the error case?
