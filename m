From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: *attrByPath functions optimizations.
Date: Tue, 24 Aug 2021 07:55:54 +0000
Message-ID: <135494.rc694595164@nixpkgs.nixlore.dev>
In-Reply-To: <135494.patch.68139ab7fe67@nixpkgs.nixlore.dev>
References: <135494@nixpkgs.nixlore.dev> <135494.patch.68139ab7fe67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135494#discussion_r694595164
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -313,6 +313,21 @@ runTests {
> [...]
> +    expected = { a = { b = true; }; };
> +  };
> +
> +  testAttrByPathDefault = {
> +    expr = attrByPath [ "a" "b" ] 0 { a = { c = "test"; }; };
> +    expected = 0;
> +  };
> +

:heart_eyes:
