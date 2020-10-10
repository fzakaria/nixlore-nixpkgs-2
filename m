From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.google_cloud_dataproc: Fix package by adding missing dependencies
Date: Sat, 10 Oct 2020 19:11:52 +0000
Message-ID: <100138.rc502822458@nixpkgs.nixlore.dev>
In-Reply-To: <100138.rc502780174@nixpkgs.nixlore.dev>
References: <100138@nixpkgs.nixlore.dev> <100138.rc502780174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100138#discussion_r502822458
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libcst/default.nix b/pkgs/development/python-modules/libcst/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  propagatedBuildInputs = [ typing-inspect pyyaml ];
> +
> +  # Test fails with ValueError: No data_provider tests were created for
> +  # test_type_availability! Please double check your data.
> +  # The tests appear to be doing some dynamic introspection, not sure what is
> +  # going on there.
> +  doCheck = false;

I did not know about `pythonImportsCheck`, thanks for pointing this out! Added.
