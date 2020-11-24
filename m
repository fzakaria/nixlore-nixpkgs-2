From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tsfresh: init at 0.17.0
Date: Tue, 24 Nov 2020 00:05:41 +0000
Message-ID: <102455.rc529076161@nixpkgs.nixlore.dev>
In-Reply-To: <102455.patch.93d2cd629b98@nixpkgs.nixlore.dev>
References: <102455@nixpkgs.nixlore.dev> <102455.patch.93d2cd629b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102455#discussion_r529076161
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pytestFlagsArray = [
> +    "tests/"
> +    "--ignore=tests/integrations"
> +  ] ++ (
> +    stdenv.lib.optional
> +      stdenv.isDarwin
> +      "--ignore=tests/units/utilities/test_distribution.py"
> +  );

my preference
```suggestion
  ] ++ stdenv.lib.optionals stdenv.isDarwin [
      "--ignore=tests/units/utilities/test_distribution.py"
  ];
```
