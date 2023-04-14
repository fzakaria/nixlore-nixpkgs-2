From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.w1thermsensor: init at 2.0.0
Date: Fri, 14 Apr 2023 03:14:49 +0000
Message-ID: <225226.rc1166237203@nixpkgs.nixlore.dev>
In-Reply-To: <225226.rc1161102739@nixpkgs.nixlore.dev>
References: <225226@nixpkgs.nixlore.dev> <225226.rc1161102739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225226#discussion_r1166237203
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/w1thermsensor/default.nix b/pkgs/development/python-modules/w1thermsensor/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytest-mock
> +    pytest-asyncio
> +  ] ++ lib.optionals (pythonOlder "3.11") [
> +    tomli
> +    # Tests for 2.0.0 currently fail on python3.11
> +    # https://github.com/timofurrer/w1thermsensor/issues/116

Ah, I didn't realize that they were independent of `doCheck`. Thanks.  I've updated the PR to use `doCheck` as you suggested.
