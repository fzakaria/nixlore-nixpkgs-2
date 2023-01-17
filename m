From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.path.append: init
Date: Tue, 17 Jan 2023 23:02:09 +0000
Message-ID: <208887.rc1072913051@nixpkgs.nixlore.dev>
In-Reply-To: <208887.patch.eac2538707ee@nixpkgs.nixlore.dev>
References: <208887@nixpkgs.nixlore.dev> <208887.patch.eac2538707ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208887#discussion_r1072913051
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/unit.nix b/lib/path/tests/unit.nix
> @@ -3,9 +3,42 @@
> [...]
> +      expected = /foo/bar;
> +    };
> +    testAppendExample4 = {
> +      expr = (builtins.tryEval (append "/foo" "bar")).success;
> +      expected = false;
> +    };
> +    testAppendExample5 = {
> +      expr = (builtins.tryEval (append /foo /bar)).success;

Maybe reference the design document or add a short explanation?
Same for `"/bar"` below.
