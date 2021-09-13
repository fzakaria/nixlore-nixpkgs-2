From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.cliff: fix missing dependency, tests and adopt to openstack team
Date: Mon, 13 Sep 2021 14:48:45 +0000
Message-ID: <137557.rc707409925@nixpkgs.nixlore.dev>
In-Reply-To: <137557.patch.54cca75528fa@nixpkgs.nixlore.dev>
References: <137557@nixpkgs.nixlore.dev> <137557.patch.54cca75528fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137557#discussion_r707409925
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cliff/default.nix b/pkgs/development/python-modules/cliff/default.nix
> @@ -23,34 +20,33 @@ buildPythonPackage rec {
> [...]
> -    "cliff/tests/test_app.py"
> -    "cliff/tests/test_command.py"
> -    "cliff/tests/test_help.py"
> -    "cliff/tests/test_lister.py"
> -  ];
> +  passthru.tests = {
> +    pytest = callPackage ./tests.nix {};
> +  };

Add: ` pythonImportsCheck = [ "cliff" ]; `
