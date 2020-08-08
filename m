From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nix-kernel: init at 0.1
Date: Sat, 08 Aug 2020 20:30:41 +0000
Message-ID: <94948.rc467501545@nixpkgs.nixlore.dev>
In-Reply-To: <94948.patch.3dd2f86d5287@nixpkgs.nixlore.dev>
References: <94948@nixpkgs.nixlore.dev> <94948.patch.3dd2f86d5287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94948#discussion_r467501545
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nix-kernel/default.nix b/pkgs/development/python-modules/nix-kernel/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    pexpect
> +    notebook
> +  ];
> +
> +  # no tests in repo
> +  doCheck = false;

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.
