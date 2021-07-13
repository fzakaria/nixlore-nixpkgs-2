From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylev: 1.3.0 -> 1.4.0
Date: Tue, 13 Jul 2021 23:18:09 +0000
Message-ID: <130136.rc669171521@nixpkgs.nixlore.dev>
In-Reply-To: <130136.rc669170933@nixpkgs.nixlore.dev>
References: <130136@nixpkgs.nixlore.dev> <130136.rc669170933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130136#discussion_r669171521
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylev/default.nix b/pkgs/development/python-modules/pylev/default.nix
> @@ -1,23 +1,36 @@
> [...]
> +  ];
> +
> +  pytestFlagsArray = [ "tests.py" ];
> +
> +  disabledTests = [
> +    # Fixture not present
> +    "test_fn"
> +  ];

Yes, please always check how upstream runs their tests. There can be subtle errors if you run pytest on unittest projects as you have seen.
