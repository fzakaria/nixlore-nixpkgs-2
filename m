From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-secret-service: init at unstable-2020-04-12
Date: Wed, 04 Nov 2020 21:34:29 +0000
Message-ID: <102764.rc517644291@nixpkgs.nixlore.dev>
In-Reply-To: <102764.rc517449744@nixpkgs.nixlore.dev>
References: <102764@nixpkgs.nixlore.dev> <102764.rc517449744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102764#discussion_r517644291
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypass/default.nix b/pkgs/development/python-modules/pypass/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    click
> +    colorama
> +    pexpect
> +  ] ++ optionals (pythonOlder "3.4") enum34;
> +
> +  # It seemed difficult to get the tests working..

The tests failing shouldn't be a blocker. You should test some functionality though, and as Python maintainers would have recommended `pythonImportsCheck`.
