From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.ansible-lint: 5.3.2 -> 6.0.2
Date: Wed, 15 Jun 2022 04:29:18 +0000
Message-ID: <166283.rc897522802@nixpkgs.nixlore.dev>
In-Reply-To: <166283.patch.9fd8faf82457@nixpkgs.nixlore.dev>
References: <166283@nixpkgs.nixlore.dev> <166283.patch.9fd8faf82457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166283#discussion_r897522802
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
> @@ -82,7 +91,7 @@ buildPythonPackage rec {
>      "test_discover_lintables_umlaut"
>    ];
>  
> -  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ansible-base ]}" ];
> +  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ ansible-core ]}" ];

We should use a patch instead because this won't work if people import ansible-lint instead of running the executable.
