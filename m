From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.surt: init at 0.3.1
Date: Wed, 14 Apr 2021 17:44:33 +0000
Message-ID: <119441.rc613451406@nixpkgs.nixlore.dev>
In-Reply-To: <119441.rc613443412@nixpkgs.nixlore.dev>
References: <119441@nixpkgs.nixlore.dev> <119441.rc613443412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119441#discussion_r613451406
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/surt/default.nix b/pkgs/development/python-modules/surt/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    pytest-cov
> +  ];
> +
> +  checkPhase = ''

I found the arguments to pytest in setup.py. If I remove the `checkPhase`, the output changes a little, being less verbose, not printing the coverage and also printing some warnings. But since all tests are still being executed and we don't really need any of the extra output anyways, I'll remove it and not even bother with `pytestFlagsArray` as suggested by @SuperSandro2000 below. This also removes the need for the extra `pytest-cov` dependency during testing.
