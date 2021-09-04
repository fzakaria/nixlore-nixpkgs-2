From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.stestr: init 3.2.0
Date: Sat, 04 Sep 2021 00:09:31 +0000
Message-ID: <136470.rc702205323@nixpkgs.nixlore.dev>
In-Reply-To: <136470.patch.45366e20d05e@nixpkgs.nixlore.dev>
References: <136470@nixpkgs.nixlore.dev> <136470.patch.45366e20d05e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136470#discussion_r702205323
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stestr/default.nix b/pkgs/development/python-modules/stestr/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    subunit
> +    fixtures
> +    testtools
> +    pyyaml
> +    voluptuous
> +  ];
> +
> +  # Tests should only run on passthru to avoid infinite recursion from `openstack-hacking`.

Other ways people sometimes achieve this is to use an overridden version of one of the packages with `doCheck` disabled _just for use in the tests_. The main version seen by the end user of course does have the tests enabled.
