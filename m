From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.typical: init at 2.7.9
Date: Wed, 13 Oct 2021 14:47:50 +0000
Message-ID: <141515.rc728144293@nixpkgs.nixlore.dev>
In-Reply-To: <141515.patch.4e2839f091ec@nixpkgs.nixlore.dev>
References: <141515@nixpkgs.nixlore.dev> <141515.patch.4e2839f091ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141515#discussion_r728144293
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/future-typing/default.nix b/pkgs/development/python-modules/future-typing/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-PsClzTzJREyjSfru2omv6g8aOx/P6XfYcOfTOoddqU4=";
> +  };
> +
> +  checkInputs = with python3.pkgs; [ pytestCheckHook typing-extensions ];
> +
> +  disabledTestPaths = [
> +    "tests/test_future_typing.py"

How can we get the tests in tests/test_future_typing.py to work?  

It fails since it does not find the encoder `future_typing` that is installed by `future-typing`.  So it seems that the encoder is not available in the test environment.    

The test file tests/test_future_typing.py use the encoder by the header with `# -*- coding: future_typing -*-` but the test fails with error `SyntaxError: unknown encoding: future_typing`. How can we fix this? 

The test file that fails is https://github.com/PrettyWood/future-typing/blob/main/tests/test_future_typing.py
